<h2 class="mb-4">Manajemen Akun</h2>
<section class="card p-4 mb-4">
 <div class="mb-3"><h4 class="mb-1">Tambah Akun</h4><p class="text-muted mb-0">Buat akun admin atau petugas baru.</p></div>
 <form method="post" action="<?= site_url('admin/users') ?>" class="row g-3 align-items-end">
  <input type="hidden" name="<?= $this->security->get_csrf_token_name() ?>" value="<?= $this->security->get_csrf_hash() ?>">
  <div class="col-md-3"><label class="form-label">Nama</label><input class="form-control" name="name" placeholder="Nama pengguna" required></div>
  <div class="col-md-3"><label class="form-label">Username</label><input class="form-control" name="username" placeholder="Contoh: petugas 1" required><div class="form-text">3–50 karakter; boleh menggunakan spasi.</div></div>
  <div class="col-md-3"><label class="form-label">Password</label><input class="form-control" type="password" name="password" minlength="8" placeholder="Minimal 8 karakter" required><div class="form-text">Contoh: password123</div></div>
  <div class="col-md-2"><label class="form-label">Role</label><select class="form-select" name="role"><option value="petugas">Petugas</option><option value="admin">Admin</option></select></div>
  <div class="col-md-1"><input type="hidden" name="is_active" value="1"><button class="btn btn-primary w-100">Tambah</button></div>
 </form>
</section>
<section class="card p-4">
 <div class="mb-3"><h4 class="mb-1">Edit Akun</h4><p class="text-muted mb-0">Ubah data, role, status, atau password akun yang sudah terdaftar. Password boleh dikosongkan jika tidak ingin mengubahnya.</p></div>
 <div class="row g-3">
  <?php foreach($rows as $r): ?>
  <div class="col-xl-6"><div class="card border p-3 h-100">
   <form method="post" action="<?= site_url('admin/users') ?>">
    <input type="hidden" name="<?= $this->security->get_csrf_token_name() ?>" value="<?= $this->security->get_csrf_hash() ?>"><input type="hidden" name="id" value="<?= $r['id'] ?>">
    <div class="row g-3">
     <div class="col-md-6"><label class="form-label">Nama</label><input class="form-control" name="name" value="<?= html_escape($r['name']) ?>" required></div>
     <div class="col-md-6"><label class="form-label">Username</label><input class="form-control" name="username" value="<?= html_escape($r['username']) ?>" required></div>
     <div class="col-12"><label class="form-label">Password baru</label><input class="form-control" type="password" name="password" minlength="8" placeholder="Kosongkan jika tidak diubah"><div class="form-text">Jika diisi, minimal 8 karakter.</div></div>
     <div class="col-md-6"><label class="form-label">Role</label><select class="form-select" name="role"><option value="petugas" <?= $r['role']==='petugas'?'selected':'' ?>>Petugas</option><option value="admin" <?= $r['role']==='admin'?'selected':'' ?>>Admin</option></select></div>
     <div class="col-md-6"><label class="form-label">Status akun</label><select class="form-select" name="is_active"><option value="1" <?= $r['is_active']?'selected':'' ?>>Aktif</option><option value="0" <?= !$r['is_active']?'selected':'' ?>>Nonaktif</option></select></div>
    </div>
    <div class="d-flex justify-content-between align-items-center mt-3"><span class="badge <?= $r['is_active']?'text-bg-success':'text-bg-secondary' ?>"><?= $r['is_active']?'Aktif':'Nonaktif' ?> · <?= html_escape($r['role']) ?></span><button class="btn btn-outline-primary">Simpan perubahan</button></div>
   </form>
  </div></div>
  <?php endforeach; ?>
 </div>
</section>
