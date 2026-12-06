<?php

if (!defined('BASEPATH'))
    exit('No direct script access allowed');

class App_model extends CI_Model {

    function __construct() {
        parent::__construct();
    }

    function insert($postdata, $table) {
        $this->db->insert($table, $postdata);
        //echo $this->db->last_query(); die();
        $insert_id = $this->db->insert_id();
        return $insert_id;
    }

    function update($postdata, $where_array = array(), $table) {
        $this->db->where($where_array);
        $result = $this->db->update($table, $postdata);
        //echo $this->db->last_query(); die();
        return $result;
    }

    function delete($where_array = NULL, $table = NULL) {
        $this->db->where($where_array);
        $result = $this->db->delete($table);
        //echo $this->db->last_query(); die();
        return $result;
    }

    function get_master_data_dropdown($masterDataTypes, $requiredCode = false) {
        $result = [];
        $this->db->select('id, master_value, master_code');
        $this->db->where('master_status','Y');
        $this->db->where_in('master_type', $masterDataTypes);
		$this->db->order_by('master_value');
        $query = $this->db->get('master_data');
        if ($query->num_rows()) {
            $res = $query->result();
            foreach ($res as $r) {
                if($requiredCode) {
                    $a['id'] = $r->id.'-'.$r->master_code;
                } else {
                    $a['id'] = $r->id;
                }
                $a['name'] = $r->master_value;
                array_push($result, $a);
            }
        }
        return $result;
    }

    function get_master_data($masterDataTypes) {
        $result = [];
        $this->db->select('id, master_value');
        $this->db->where('master_status','Y');
        $this->db->where_in('master_type', $masterDataTypes);
		$this->db->order_by('master_value');
        $query = $this->db->get('master_data');
        if ($query->num_rows()) {
            $result = $query->result_array();
        }
        return $result;
    }

    function getUserRecordCount($userId = NULL, $tableName=NULL) {
        $this->db->select('id');
        $this->db->where('user_id', $userId);
        $query = $this->db->get($tableName);
        //echo $this->db->last_query(); die();
        return $query->num_rows();
    }

    function checkIfExists($metaType, $metaValue) {
        $this->db->select('id');
        $this->db->where('master_type', $metaType);
        $this->db->where('master_value', $metaValue);
        $query = $this->db->get('master_data');
        //echo $this->db->last_query(); die();
        return $query->num_rows();
    }
}
