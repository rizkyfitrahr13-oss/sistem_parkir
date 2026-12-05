<?php defined('BASEPATH') OR exit('No direct script access allowed');
class Admin extends MY_Controller {
 public function __construct(){parent::__construct();$this->require_admin();}
 public function users(){ if($this->input->method()==='post'){$id=(int)$this->input->post('id');$name=trim($this->input->post('name',TRUE));$username=trim($this->input->post('username',TRUE));$password=(string)$this->input->post('password');$role=$this->input->post('role',TRUE)==='admin'?'admin':'petugas';$active=(int)(bool)$this->input->post('is_active');
   $error='';
   if($name==='')$error='Nama wajib diisi.';
   elseif(!preg_match('/^[A-Za-z0-9][A-Za-z0-9_. -]{2,49}$/',$username))$error='Username harus 3–50 karakter, diawali huruf/angka; boleh memakai spasi, titik, garis bawah, atau tanda hubung.';
   elseif(($id===0 && strlen($password)<8) || ($password!=='' && strlen($password)<8))$error='Password minimal 8 karakter. Password "password123" sudah memenuhi aturan.';
   elseif($this->db->where('username',$username)->where('id !=',$id)->count_all_results('users'))$error='Username sudah dipakai akun lain.';
   elseif($id && !$this->db->where('id',$id)->count_all_results('users'))$error='Akun yang akan diedit tidak ditemukan.';
   if($error!=='')$this->session->set_flashdata('err',$error);else{$v=array('name'=>$name,'username'=>$username,'role'=>$role,'is_active'=>$active);if($password!=='')$v['password']=password_hash($password,PASSWORD_DEFAULT);if($id)$this->db->where('id',$id)->update('users',$v);else $this->db->insert('users',$v);$this->audit('user_management','Simpan akun '.$username);$this->session->set_flashdata('ok','Akun tersimpan.');}redirect('admin/users');}
  $this->page('Pengguna','admin/users',array('rows'=>$this->db->get('users')->result_array())); }
 public function types(){if($this->input->method()==='post'){$id=(int)$this->input->post('id');$name=trim($this->input->post('name',TRUE));$v=array('name'=>$name,'first_hour_rate'=>(float)$this->input->post('first_hour_rate'),'next_hour_rate'=>(float)$this->input->post('next_hour_rate'),'is_active'=>(int)(bool)$this->input->post('is_active'));if($name&&$v['first_hour_rate']>=0&&$v['next_hour_rate']>=0){if($id)$this->db->where('id',$id)->update('vehicle_types',$v);else $this->db->insert('vehicle_types',$v);$this->audit('rate_change','Perubahan tarif '.$name);$this->session->set_flashdata('ok','Jenis/tarif tersimpan.');}else $this->session->set_flashdata('err','Data tarif tidak valid.');redirect('admin/types');}
  $this->page('Jenis & Tarif','admin/types',array('rows'=>$this->db->get('vehicle_types')->result_array()));}
 public function logs(){$this->page('Audit Log','admin/logs',array('rows'=>$this->db->select('activity_logs.*,users.name')->from('activity_logs')->join('users','users.id=activity_logs.user_id','left')->order_by('activity_logs.id','DESC')->limit(300)->get()->result_array()));}
}
