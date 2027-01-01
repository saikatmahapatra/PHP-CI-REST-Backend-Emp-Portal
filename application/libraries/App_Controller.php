<?php

defined('BASEPATH') or exit('No direct script access allowed');
require APPPATH . 'libraries/REST_Controller.php';
class App_Controller extends REST_Controller
{

    var $responseData = array();
    var $statusCode = '';
    function __construct()
    {
        // Construct the parent class
        parent::__construct();
        // Common Response Array
        $this->responseData = [];
        $this->responseData['status'] = null;
        $this->responseData['message'] = null;
        $this->responseData['statusCode'] = null;
        $this->responseData['data'] = null;
        $this->responseData['token'] = null;
        $this->statusCode = REST_Controller::HTTP_INTERNAL_SERVER_ERROR;

        // models
        $this->load->model('user_model');
        $this->load->model('app_model');
    }

    function isAuthorized()
    {
        $res = $this->authorization_token->validateToken();
        if ($res['status'] == FALSE) {
            $this->responseData['message'] = $res['message'];
            $this->responseData['statusCode'] = 'AUTH_INVALID_TOKEN';
            $this->statusCode = REST_Controller::HTTP_UNAUTHORIZED;
            $this->response($this->responseData, $this->statusCode);
        }
        if ($res['status'] == TRUE) {
            return $res['data'];
        }
    }

    function getUserId()
    {
        $res = $this->isAuthorized();
        return $res->userId;
    }

    function getUserRoleId()
    {
        $res = $this->isAuthorized();
        return $res->userRoleId;
    }

    function createNewSiteMeta($metaType, $metaValue)
    {
        $postdata = array(
            'master_type' => $metaType,
            'master_value' => trim($metaValue),
            'master_created_by' => $this->getUserId()
        );
        //print_r($postdata); die();
        $countOfRecords = $this->app_model->checkIfExists($metaType, trim($metaValue));
        if ($countOfRecords == 0) {
            $insert_id = $this->app_model->insert($postdata, 'master_data');
            return $insert_id;
        } else {
            return 'exists';
        }
    }

    function updateSiteMeta($id, $metaValue)
    {
        $postdata = array(
            'master_value' => trim($metaValue),
            'master_updated_by' => $this->getUserId(),
            'master_updated_on' => date('Y-m-d H:i:s')
        );
        $where = array('id', $id);
        //print_r($postdata); die();
        $insert_id = $this->app_model->update($postdata, $where, 'master_data');
        return $insert_id;
    }


    public function response($data = NULL, $http_code = NULL, $continue = FALSE)
    {
        if (is_array($data) && !isset($data['statusCode'])) {
            $data['statusCode'] = $this->buildResponseStatusCode($data);
        }

        return parent::response($data, $http_code, $continue);
    }

    private function buildResponseStatusCode($data = array())
    {
        $controller = isset($this->router) ? strtoupper($this->router->fetch_class()) : 'API';
        $method = isset($this->router) ? strtoupper($this->router->fetch_method()) : 'RESPONSE';
        $status = isset($data['status']) && $data['status'] === 'success' ? 'SUCCESS' : 'ERROR';

        return $controller . '_' . $method . '_' . $status;
    }

    function checkRolePermissions($checkPermissions = array())
    {
        $matchCount = 0;
        $result = false;
        $userRoleId = $this->getUserRoleId();
        $arrUserPermissions = $this->user_model->get_user_role_permission($userRoleId);
        if (isset($checkPermissions) && count($checkPermissions) > 0) {
            if (isset($arrUserPermissions) && count($arrUserPermissions) > 0) {
                $matchCount = count(array_intersect($arrUserPermissions, $checkPermissions));
                if ($matchCount > 0) {
                    $result = true;
                } else {
                    $result = false;
                }
            } else {
                $result = false;
            }
        } else {
            $result = true;
        }

        if ($result == false) {
            $this->responseData['message'] = "You do not have permission to access ot perform this operation. You account might be blocked due to multiple attempts.";
            $this->responseData['statusCode'] = 'AUTH_FORBIDDEN';
            $this->statusCode = REST_Controller::HTTP_UNAUTHORIZED;
            $this->response($this->responseData, $this->statusCode);
        }
    }
}
