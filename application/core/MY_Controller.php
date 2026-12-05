<?php defined('BASEPATH') OR exit('No direct script access allowed');
class MY_Controller extends CI_Controller {
 protected $me;
 public function __construct(){ parent::__construct(); $this->me=$this->session->userdata('user'); }
 protected function require_login(){ if(!$this->me){ redirect('login'); exit; } }
 protected function require_admin(){ $this->require_login(); if($this->me['role']!=='admin'){ show_error('Anda tidak memiliki hak akses.',403); } }
 protected function page($title,$view,$data=array()){ $data['title']=$title; $data['me']=$this->me; $this->load->view('layout/header',$data); $this->load->view($view,$data); $this->load->view('layout/footer',$data); }
 protected function audit($action,$description=''){ $this->db->insert('activity_logs',array('user_id'=>$this->me ? $this->me['id'] : NULL,'activity'=>$action,'description'=>$description,'ip_address'=>$this->input->ip_address())); }
}
