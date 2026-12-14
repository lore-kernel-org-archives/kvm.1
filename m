Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797232098;
	b=dHxyU6AuM4iv0kSerCXONGmlxO9ESCn/C1p1hGOX+qMCs7kXCWojlHohFncjWOCR89YZ
	 o4i1mC0rrmwzJZuZZY1CBXSORCJINE5+u3FpVSDSzaeV/q+7RO9I12dhkAH7gWwe1joyT
	 y4GUSN3zPC1oMLzsPePJHvC6KlP6zwCWxX3K94t6SIuUzIbpGudSWHi7oZgoy8qmVZ4dG
	 zRqjEf+ol2uQyv4r/9UYlx3BghjZM1bai4P9h4nh0umeeejbSb3m60KkTx9aVDHXPx7ek
	 EflD/NvCAQT2n9caTPpnlTDghlLURit5wAZ6IgkJc0ZlLWb/vIh4OPiRtwv2J1U4EZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232098;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=i8HMglPRQwQTo10ynLnlipFCHHpOEPg3I16JgtW9w3s=;
	b=SNvIRBOX5zejiW/cRRKaW+25FhqVpQU8rFy/RL8fTaMrR20x9BrHg/5ZpajHuz5O5y87
	 B2xY+ySdp+IBAiwus1pTMyYqfh6+d8TFGq62jSYcyrWAxk2bGVioHtntLGviBc6ohb8LN
	 SUvK9pDEbQ1ZP3gDbqloiwO5+/lEcje1wTdf4scbu8/dtHJALcl4AVrHrSOoUKsFYRb34
	 J5c30ipzXyNgrTNO3vhNrtgFE2P7joeEVXBHNTK7eWq/DKMqR6IRgt7hH/j69bFhrap1R
	 WUrsQag3wfvs/sU9NMYYl6Ck6cUktJGvJ3Xn05Zwnccgu7hyPGPUuDBHK/52rSfqsVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0FOue8Vg;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7727D606A686
	for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 07:08:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7727D606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0FOue8Vg
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f04f61282dso14989355ad.1
        for <kvm@vger.kernel.org>; Sun, 13 Dec 2026 23:08:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797232098; x=1797836898; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=i8HMglPRQwQTo10ynLnlipFCHHpOEPg3I16JgtW9w3s=;
        b=0FOue8Vg5bnzA5jrSdW13zoFuFA1A46i9hFrEAhldCahNcXfgIt0khda3s7U1GTeLc
         xAtPG8zF5LmghjGVWVURD/rzeW0gMTNdLwVZtPLuuJ0qEf2UCFP6SZlIMUkVQXDss+nr
         cgtXupOwkds06I1eyCQhT39HEmsJNtvnwqX+NfOtQrymjBRttzOHJLQB7Pf6Z5ykzcBb
         RQXY/dDMd7iNJyttgmiGUrSVdShub2zyCVcGAZR+1llA7OI4BoxN+jVjQVnaxZw97nDg
         +yGHrTSMbG75/6wHf0K8fvMT+x/CRNTwElP6Z3bDFl9I29fgAXi1cFx8tAXiKw24W/9q
         5+UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797232098; x=1797836898;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i8HMglPRQwQTo10ynLnlipFCHHpOEPg3I16JgtW9w3s=;
        b=Tvy8aSM/wdg/Cc40kxWld20/0sVi+eKyaaYktXB5aOFPdQNLthaaTqn5soNWsUr1Fl
         ul0YMSFjF8YpsnaiYdfj3HLOB1EHXUAN+JTeqYnDNM9uEvrJvbTeW8/ozlOt/svp9fd9
         pIt6SKUwXKwVwFtQ2ocFIGjownL2sNbm46CQIB52Sme6vl9KqHkDQ7qZpMu9o9nWCxqq
         r/0DIhi/bhC2u20DKmpbOZjFuHKiK055pZk3exi2gCMdIVVpo/BmbNJmGd0wB18Fs6h7
         F6GD8NxjwihEGAx0jKiPiyDlr/liLYtQoPUH4RZy7YP4Z+7e0E/3+uSH14FYSNW753qi
         +iPA==
X-Forwarded-Encrypted: i=1; AL+hErEjq98ypFOr+IbWfI9smnxWcA72AEKeDVQkPNi+V/lQoliTXNAeJVNm9LkI2WfYPFc6WEo=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+fwq4lzQvB5uwcFPiheqEy5V28qWQPOOLrA7eV+VoHQjXOVMU
	y8guOO/NhNfFKvurIBiRDR3Okt4GG9t+3HT8f5+hQICJ9lcLk0Jk4sGF
X-Gm-Gg: AZFdTZdjlHoX0BqJmGLTem7orONj6TF2AJT5JDT2oJDjW3UMfuAFvkwqm2E7ZzjbPXj
	JJHt6mLSFDAiYBk8aCoPfvu4eXQrWSUYUVmuSxkxnTzwV8Nxm/qJ1732wDqBtC+9RgFLuJwP78D
	jWXBcqKMqMt64ctsUF0nOgA4Nx7iuLfdf9Oj3ALlpnjHa/UzZKxnwbaYX0g1elXvcMc/7VvMqF1
	ghDfooTyLBY3mIVRmjTn+0a5pEwROKgUGXlhzo936bDWmlkUeFCEMHuA4y3ZgEiZr1v4cwDTBm4
	7efOQ16VdJRyQryghPsxlPd8F4u6XS0TXRneqLlaulY4xceSlrPnRj15yXZlI46of/fvSS8WWb8
	47Lsv/J96kfFLCaALcpRW6nvSwa14AEOWIY0Xg84Qz+SFGab20tHlVQ2guBayQ7Dg8XB7uwr0BY
	GufqGzokeviCVFWJsJAWimDzTErddh0jnz08q0G/3kuY/YOzN5UCdOHnRjvBAlbycc8nS2sS2EG
	rY4FUcfFKJ0cSAA/xvxJzSpb5TjwsAe8aO9Ni8JbBhajjaqHdpn8jr2nQsAizTYbQXxOzSrmOZq
	TlfOdYOTvpEHs47zrQTJYkKdrg==
X-Received: by 2002:a17:903:289:b0:2ed:1ef3:9ec with SMTP id d9443c01a7336-2f4a929a2efmr45226405ad.14.1797232097234;
        Sun, 13 Dec 2026 23:08:17 -0800 (PST)
Received: from dbg-srv ([188.253.12.39])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3bba958sm33761985ad.76.2026.12.13.23.08.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:08:16 -0800 (PST)
From: Jia Jia <physicalmtea@gmail.com>
To: Mike Christie <michael.christie@oracle.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Nicholas Bellinger <nab@linux-iscsi.org>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] vhost-scsi: require NUL-terminated vhost_wwpn in endpoint ioctls
Date: Mon, 14 Dec 2026 07:07:32 +0000
Message-ID: <20261214070733.14714-1-physicalmtea@gmail.com>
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

The endpoint ioctls pass vhost_wwpn to strcmp() and string formatting
without checking for a NUL terminator. A name can extend into the
following vhost_tpgt field and match a configfs target name longer than
the vhost_wwpn array. SET_ENDPOINT then saves an unterminated name.

On release, that saved name can fail to match the target, causing
vhost_scsi_clear_endpoint() to return before clearing the TPG's
vhost_scsi pointer. The device is still freed, leaving a dangling
pointer that LUN link and unlink callbacks can dereference.

SET_ENDPOINT accepted a non-NUL 224-byte WWPN. Closing the fd and
linking a LUN then reported:

  BUG: KASAN: slab-use-after-free in vhost_scsi_do_plug+0x44/0xf0
    vhost_scsi_port_link
    target_fabric_port_link
    configfs_symlink

During release, t.vhost_tpgt was 0, so cleanup's strcmp() failed to
match the target name.  The object was allocated by vhost_scsi_open()
and freed by vhost_scsi_release().

Reject SET_ENDPOINT and CLEAR_ENDPOINT requests without a NUL byte in
vhost_wwpn. This also ensures the saved name and the copy used during
release are terminated.

Fixes: 057cbf49a1f0 ("tcm_vhost: Initial merge for vhost level target fabric driver")
Signed-off-by: Jia Jia <physicalmtea@gmail.com>
---
 drivers/vhost/scsi.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/vhost/scsi.c b/drivers/vhost/scsi.c
index 8beeff06a7a7..cfba2dc749d7 100644
--- a/drivers/vhost/scsi.c
+++ b/drivers/vhost/scsi.c
@@ -2477,6 +2477,9 @@ vhost_scsi_ioctl(struct file *f,
 			return -EFAULT;
 		if (backend.reserved != 0)
 			return -EOPNOTSUPP;
+		if (!memchr(backend.vhost_wwpn, '\0',
+			    sizeof(backend.vhost_wwpn)))
+			return -EINVAL;
 
 		return vhost_scsi_set_endpoint(vs, &backend);
 	case VHOST_SCSI_CLEAR_ENDPOINT:
@@ -2484,6 +2487,9 @@ vhost_scsi_ioctl(struct file *f,
 			return -EFAULT;
 		if (backend.reserved != 0)
 			return -EOPNOTSUPP;
+		if (!memchr(backend.vhost_wwpn, '\0',
+			    sizeof(backend.vhost_wwpn)))
+			return -EINVAL;
 
 		return vhost_scsi_clear_endpoint(vs, &backend);
 	case VHOST_SCSI_GET_ABI_VERSION:
-- 
2.34.1
