<?php
define('ENVIRONMENT', isset($_SERVER['CI_ENV']) ? $_SERVER['CI_ENV'] : 'development');
date_default_timezone_set('Asia/Jakarta');
switch (ENVIRONMENT) { case 'development': error_reporting(E_ALL); ini_set('display_errors', 1); break; case 'testing': case 'production': error_reporting(0); ini_set('display_errors', 0); break; default: header('HTTP/1.1 503 Service Unavailable.', true, 503); echo 'Environment not set.'; exit(1); }
$system_path = 'system'; $application_folder = 'application'; $view_folder = '';
if (($_temp = realpath($system_path)) !== FALSE) $system_path = $_temp.DIRECTORY_SEPARATOR; else $system_path = strtr(rtrim($system_path, '/\\'), '/\\', DIRECTORY_SEPARATOR.DIRECTORY_SEPARATOR).DIRECTORY_SEPARATOR;
if (!is_dir($system_path)) { header('HTTP/1.1 503 Service Unavailable.', true, 503); echo 'Folder system/ CodeIgniter 3 belum tersedia. Ikuti README.md.'; exit(3); }
define('BASEPATH', $system_path); define('FCPATH', __DIR__.DIRECTORY_SEPARATOR); define('SYSDIR', basename(BASEPATH));
$application_folder = (($_temp = realpath($application_folder)) !== FALSE) ? $_temp : FCPATH.$application_folder;
define('APPPATH', $application_folder.DIRECTORY_SEPARATOR);
if ($view_folder === '') $view_folder = APPPATH.'views';
if (($_temp = realpath($view_folder)) !== FALSE) $view_folder = $_temp.DIRECTORY_SEPARATOR;
else $view_folder = strtr(rtrim($view_folder, '/\\'), '/\\', DIRECTORY_SEPARATOR.DIRECTORY_SEPARATOR).DIRECTORY_SEPARATOR;
if (!is_dir($view_folder)) { header('HTTP/1.1 503 Service Unavailable.', true, 503); echo 'Folder view tidak ditemukan.'; exit(3); }
define('VIEWPATH', $view_folder);
require_once BASEPATH.'core/CodeIgniter.php';
