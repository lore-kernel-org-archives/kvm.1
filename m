Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797232437;
	b=h/YPLyiw6d0pqnKR07v0LFAmMRw4egvMFtH3d/8UsSaixrKdSV+wVWdccLu/SWZlNysT
	 Pocd4QGxIJE3Ckko6fe0bBt2S0XYg7ivS54PFekVrc+b0clwMB66WPSAQ+73e3HBmlbXI
	 aO59qzHiT8xcUDK7U9XG8gOQUt89WMLC0pCH9nl9cQGzHl5YipqzbAy0L1lAl3V2j3WWD
	 BdyXX8AaXTT1xnpb3WtGL+ku6RH2440q4zurVeCIsyfnqYHVEzzBLzgMWUImKmS0US6Vw
	 ZgYL7RdtnAfwWU5zrrv9pkHLbl1T74uu+zsMJ/y5u3Yekp4PPyIFyZ16iolFEROb2TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232437;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lC1awUuLawY2nI5kYJ5TMP+RhcUBXa+pGSqzpb5spfI=;
	b=WI8nmnH7eh8FZVn7+w6HxHqSBssZMEq/l5awBG3EUOEttA0cDhRwtAJ33bLM+rYcj0Mo
	 9UC/Ge06dMcWqV0SQjq5Zsd0JKlRzIrrVv5t42SgokbeGFKm8cTAx8qkNQgGn7HNmwPFj
	 SrOjPTMu84CJ03F7SGEFTHKD6G/3wTuYL/94+W37ReMmlmIQ42y6VWL2g4gBGKfgMrB9w
	 UbNcBbzzeINN6VVBXuxsMhl309fHNusCHnAkDExNLZaSgUifOBmTO2s6zkuWN3A5mwgX0
	 4acT91OQow/IKWaqRvjER0Uc2EASsFi3pqo6V58nx2Qqaur+PZk/eHwYIcyQ+FZOb3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xUAYv4El;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A883606A339
	for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 07:13:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A883606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xUAYv4El
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so2078912a12.0
        for <kvm@vger.kernel.org>; Sun, 13 Dec 2026 23:13:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797232437; x=1797837237; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lC1awUuLawY2nI5kYJ5TMP+RhcUBXa+pGSqzpb5spfI=;
        b=xUAYv4ElHciuVjJzOA4OlSrLBpcd1IOonofwGLZnYD7hpZqD0I1DmmTf9mpw4fOxC1
         uy2pn7SwcxFIvrgUHatsqPKSsBvi8eYB05/s0eOuJOlMwVXd2znrZfbmeslVkujQP7F0
         Ep7rafBEP6jeEWFRNUeSPPn8cVbOkrmRJ2h5IvN1oM2D/EccNtLlOOj57Qcmk29Z9zoX
         laKHvpWE3ck+mHae0QJ2K9r6yZ+38Larft9MNNMkHwRSiKAMmqlQL9d81S1oJ01QIZls
         fXC+h9houxVWuuqzZMqjVhdl9O21IJ7FJX7TJSsWdo7fKjmjUKevcpYrED59oCDWQEw0
         otIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797232437; x=1797837237;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lC1awUuLawY2nI5kYJ5TMP+RhcUBXa+pGSqzpb5spfI=;
        b=s5WY4h1bZ7oiEpMr6AfhRRwFQZnpH5b2NV1dKlbZqOANfTw8TvSU8nULPKkjcks4Gx
         40C6GNfjo8PhbfJ87If/xvO0nkk33kPag4dEW9ick2T0GXS3+MdkKIYSYSzCNXSXt2lB
         aIoBSwm0IcG9ZGfAJnlFPT5AqXQZeEjzfFiMcLn1yU5x8z4eICeOvcqtChtOh/fC3s3m
         /aol354+WslRSBnMqzxZoOq1rC8OJd+feiqYvnh9Q2eysgj+r/qDppeB8s9JYuq4q5om
         mMTtv9kqh6Vo3moRFFbISxwEvOkITCTD5lRKcrZfeNNYtPdY59fcGhhqvDzGIAu1h21U
         oGtg==
X-Forwarded-Encrypted: i=1; AL+hErHr5+tXiJkiFU4qziQgdYkf4s9XyFQUn8l9Raoyhz6SQsI+LL8W0HOAUu2zWatLollIv/A=@vger.kernel.org
X-Gm-Message-State: APuU4Z8xOmXoaW+S2J2H8ZK6ViytR4+vWKvO+6O4KTLbLjNqQSqyaRHr
	HJU1QgGh79WXsN6eyyhzqar72R+qMO0ZyEFyJIx681Ilk+Xr+WOji5qV
X-Gm-Gg: AZFdTZcqx5Jlf6sI0cdZKtjOcnfb+AVEAKgucv3XOVLeB7n3LCzxiEVjxcztPXAT3um
	UTUXsBhjQIShC1saqTaNgseM8CtAyJQvaBcnmR3AFS9PSRc8hNsfgNN10XyIBenmRMmEnpgynXk
	UYh/RT6CxtGZoL9/6kzBvAxFHEuw5XimKN2gDwIPru7ahpzVAsKm+XWpyQoT6E5xxYTjK5Qhwvu
	Zn/9T3ILpmMLSsnGFD0IoBt+wgYrvq3ik9Ml9ducXLMLo61VU05u4ld3FBr856lRCYEfGXOu/Sx
	Fa7+eW21cxawBq07AZGyxuSbHjAcd60lbL+hH8U5onEbBsNb3oYCwf+sm5wc/UcL53c/7D6rcB1
	70sx9wAfCG6iP3i1eCU5CvuRUrMCXKaEls3ynwgWpHDWx7IGYnAbkPJaBp94SioyNaIgL16wvXl
	kEx8Xy5//sV5XrjmPThrtTwp8IoGsy/HsDY5TzdZgEcfLjQ/wDLX9+PlbIq2C1roVXFRWRBH9+v
	zJTXlRkB1xH3MW5fR8qwmEIO/sKhgPBDUxhFgTGW/kTneMh6NjYiyICJLwtPfTvfLp0g58Em6f5
	jVkc88cBJv4w/xtOkGpzByEdP5E=
X-Received: by 2002:a05:6372:45ae:b0:3eb:affa:32c9 with SMTP id adf61e73a8af0-4233b54e7abmr4739786637.0.1797232436226;
        Sun, 13 Dec 2026 23:13:56 -0800 (PST)
Received: from dbg-srv ([188.253.12.39])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbe43d4sm2546760a12.20.2026.12.13.23.13.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:13:55 -0800 (PST)
From: Jia Jia <physicalmtea@gmail.com>
To: Mike Christie <michael.christie@oracle.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] vhost-scsi: avoid empty entries in the bounce SGL
Date: Mon, 14 Dec 2026 07:13:12 +0000
Message-ID: <20261214071312.15129-1-physicalmtea@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The misaligned I/O fallback packs data into bounce pages, so it may
need fewer entries than the scatterlist allocated for the guest iovecs.
vhost_scsi_copy_iov_to_sgl() still fills the entire table, allocating
unused pages and passing trailing zero-length entries to the backend.
With iblock, those entries trigger a warning in bio_add_page().

A 512-byte WRITE(10) split across 257 misaligned data descriptors
completed with response 0x00 and triggered:

  WARNING: block/bio.c:1052 at bio_add_page+0x1f8/0x3e0
  Call Trace:
   iblock_execute_rw+0x3f5/0x7d0 [target_core_iblock]
   ...
   vhost_scsi_write_pending+0xe/0x20 [vhost_scsi]
   ...
   target_queued_submit_work+0x56/0x160 [target_core_mod]
   ...

When the bounce buffer needs fewer entries, reallocate the SGL to match
its page count before filling it. This also puts the end marker after
the last data entry for target helpers that walk the list with sg_next().

Fixes: 5ced58bfa132 ("vhost-scsi: Fix alignment handling with windows")
Signed-off-by: Jia Jia <physicalmtea@gmail.com>
---
 drivers/vhost/scsi.c | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/drivers/vhost/scsi.c b/drivers/vhost/scsi.c
index 8beeff06a7a7..1a8582a3ca41 100644
--- a/drivers/vhost/scsi.c
+++ b/drivers/vhost/scsi.c
@@ -1090,10 +1090,26 @@ vhost_scsi_mapal(struct vhost_scsi *vs,
 
 	ret = vhost_scsi_map_iov_to_sgl(cmd, data_iter, &cmd->table,
 					cmd->tvc_sgl_count, false);
-	if (ret == -EINVAL)
+	if (ret == -EINVAL) {
+		unsigned int bounce_sgls =
+			DIV_ROUND_UP(iov_iter_count(data_iter), PAGE_SIZE);
+
+		if (bounce_sgls < cmd->tvc_sgl_count) {
+			sg_free_table_chained(&cmd->table, vs->inline_sg_cnt);
+			cmd->table.sgl = cmd->sgl;
+			ret = sg_alloc_table_chained(&cmd->table, bounce_sgls,
+						     cmd->table.sgl,
+						     vs->inline_sg_cnt);
+			if (ret) {
+				cmd->tvc_sgl_count = 0;
+				return ret;
+			}
+			cmd->tvc_sgl_count = bounce_sgls;
+		}
 		ret = vhost_scsi_copy_iov_to_sgl(cmd, data_iter, &cmd->table,
 						 cmd->tvc_sgl_count, data_dir);
+	}
 	if (ret < 0) {
 		sg_free_table_chained(&cmd->table, vs->inline_sg_cnt);
 		cmd->tvc_sgl_count = 0;
 		return ret;
-- 
2.34.1
