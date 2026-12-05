<?php defined('BASEPATH') OR exit('No direct script access allowed');
class Auth extends CI_Controller {
 public function login(){ if($this->session->userdata('user')) redirect('dashboard'); $error='';
  if($this->input->method()==='post') { $u=trim($this->input->post('username',TRUE)); $p=(string)$this->input->post('password'); $row=$this->db->get_where('users',array('username'=>$u,'is_active'=>1))->row_array(); $ok=$row && password_verify($p,$row['password']);
   $this->db->insert('login_logs',array('user_id'=>$ok?$row['id']:NULL,'username'=>$u,'event'=>$ok?'login_success':'login_failed','ip_address'=>$this->input->ip_address()));
   if($ok){ $this->session->sess_regenerate(TRUE); unset($row['password']); $this->session->set_userdata('user',$row); $this->db->insert('activity_logs',array('user_id'=>$row['id'],'activity'=>'login','description'=>'Login berhasil','ip_address'=>$this->input->ip_address())); redirect('dashboard'); }
   $error='Username atau password salah.';
  }
  $this->load->view('auth/login',array('error'=>$error));
 }
 public function logout(){ $u=$this->session->userdata('user'); if($u){$this->db->insert('login_logs',array('user_id'=>$u['id'],'username'=>$u['username'],'event'=>'logout','ip_address'=>$this->input->ip_address()));$this->db->insert('activity_logs',array('user_id'=>$u['id'],'activity'=>'logout','description'=>'Logout','ip_address'=>$this->input->ip_address()));} $this->session->sess_destroy(); redirect('login'); }
}
