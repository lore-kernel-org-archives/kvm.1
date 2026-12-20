Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797801639;
	b=rkjDboVjy5VyYMDB6US8pHugGVgyzME464m5VHY2fTmnmSTLffN+goLOhySpayffQUFL
	 Got+txPnaZ5PJCQP1LfuqZZbZysTEhddosO1cX63PfVAmeDtmZKzFGE+iepAIiFWrZjCb
	 eg4lhp9Oxf5wUDgMyTnGYFN8e8bHjQEnSG14Re8+6y4g26Hx+AtDkp5bu9YDQ5aWIq7JZ
	 uhYAqbtzjjzKdtaluaRHnr1N+AStvNtzvXZXjlpL9mMMi+XK7iwtUkfa6OVGc/6TQApAX
	 BRbmWwDf9ZxmznmAfLfiOS5bOyEF//0nT6WcNCED/uszCsRvlP2MRQLf097MBY7L88w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797801639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=57sQgiGT/UbQJDRAXTaGbN+WcMr5ZrRgJOR0s5TKbiY=;
	b=Jlz5bq2p2ZFmnU53oSI4yUJaWp1L6CchUCs0oRtDMz3cfhkn2K/tZFBijLcDZgTus8mJ
	 xCGYLSXRx7VrNx1H1maZvWsAlQ+dYYPuXiSHxxt+Xp4Dx48EA9FD1q4WCXHZIwqVIIrzb
	 J86BtbvSeLBiYVX1VGZp8MPWLHz7236JGMkjxU/vuNAkdIhRWnoXjuc2jfmxagKdFVE3H
	 QUlcAxvo2XWk03vyeZCdh5i8+DmVn9a3x1P7z7FzwuTJlqo+2lJ2gx0Pgtown+oo4vRO1
	 C5ySHZh4HZ+0JEXxWIejjF6HAVOYuaMWXNHe0SuLSnupRcZQyxQ0K45ayPyo7jOskrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HK98Noce;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EB21606A32F
	for <kvm@vger.kernel.org>; Sun, 20 Dec 2026 21:20:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EB21606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HK98Noce
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so35697515e9.1
        for <kvm@vger.kernel.org>; Sun, 20 Dec 2026 13:20:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797801637; x=1798406437; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=57sQgiGT/UbQJDRAXTaGbN+WcMr5ZrRgJOR0s5TKbiY=;
        b=HK98NocesRJtEFNGfAMohaXTmBnvMV2lu2zLLbmTSYs1Ob4YkAYK4vXLUUVA4oYvYE
         nA+FzzL7t5SMmAz7N8LbDxyWN7QlAgG+d0ZMkAC+oxvl2u2WzeRWJmOHfOjoEU2bJxrY
         4UNlfFIccocqee6HQelwmpAcG9/fRE8PXG+m56oL3jm+Xb0sU3/jD0xMKgnTheRLeVfr
         KfnbEXTRfY70431Q+dnCbelKlL6fFrJpveVbG8lIfrogy1wuJjFIcWLW8tI+A1/qKud9
         lyw85ApFUFkKG0BGeSZfzoOSd0XtDT6XtcsLOUU00sSZrf1s/kkMrHCy4qs0QW3/6Thl
         mUDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797801637; x=1798406437;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=57sQgiGT/UbQJDRAXTaGbN+WcMr5ZrRgJOR0s5TKbiY=;
        b=01cVYgM/PcluzEOcc/f39t52RMC8ZVRqSUqXXB2IFSYJQafM7c48zbEK9ysk201WOM
         S/aU5F+Go9lJBOl/VtKCbLpLvFpmKBRNP8VovmtFMnjCslcRqjK2YaZGlQ1xc64rgbjl
         jr0D+6Qrj5u2Kt0v3IxQXEVk43GI1wF70TYnsAr+MMAbL+e2IfjVMYr73Jk4u0ggF6Nw
         sZo96iQcg3nifrBBPvoj8Qq7lvVnvmzt0xgxtIeIxeXcc9tndfiwZ33ETOuks276aRL6
         zhlSLzQ+0FAmVE31WaPoSwnoLDxGtIlfOwCihRTxF6ZYy48oxL39N5Z4+pn3uMrxwM4M
         QuNA==
X-Forwarded-Encrypted: i=1; AL+hErHr9lUufvBYvCC0DIaYZXZGCGxpLUqjQhxTfSMAYIR3bJHGQVgFGq8gFZmfD+3HOD2Tu9c=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3JaUXQSIGVO/ck5nlAwYBAlipOgH7Z55Syq4EJJFGkhc04ybt
	l6R37LeOLGB7KpMPdwQ4d4jlDIV4EJCjlTH+lpPAlvBMciTApgyiif+D
X-Gm-Gg: AZFdTZdIt0HdovSP0eTf9lpmG0W0+sc+OpOWgpoins0Yp/lRDkgzXzBLJnE0kwd/Yf4
	vwCxnMqhsJkQf0WEWAmlKDqzAAJ7LzlALCI0wpOEOpkYpDOeEnSk6XU+RUMg94b/Eac4tFWvkTy
	AIFpf89ge09Uo/qPEUQ/taUrz0qNmhE8EE4IIxpwngnUoDlXJvJYO87qr+WcQgAfTnbajVG2e0t
	a1hebX72htxLtLbca99ASrk9dLSqQLjabzlZ+CqMJ0EB3+iQAp99YgGC2aebnyokTqZXGikEM0F
	pJ8mqv/6Na88cMIeomQwwE4Sxo531fAkHCYYO0BPo0F0FTEvH77yDDP0QlH74zXHvPVwWFaxBE9
	OgPUMaJy2m6t7zGdM16K2H3/++B7gXxpSJNjEYnNxpfxI2zyi+KApnr1hpj9t28X9wGkiYn+Qlo
	f87pfSEMHVal6+MEloPJvR7+nTto0S0Sv4zx7+oBa06SSnO8TWmgjhDJwsnf6Gw5a3Qr2CyYB+L
	1R82M4QMxAOKQsdGD5mHW8sJgnQvs3slSQD3J4Jp2UR6dIhi7YiBVpWWKjkenR9LmIAhXLgoXTS
	1F9mqrANzkbAuGRNpGBTnq89ZrXCRcw0NVyo8EYOc6QbL9lBUdovtaOrPnQbsPYjTiEq1tczww=
	=
X-Received: by 2002:a05:600c:83c8:b0:4bc:2d6b:66d2 with SMTP id 5b1f17b1804b1-4bdb28a92d4mr86481405e9.11.1797801636907;
        Sun, 20 Dec 2026 13:20:36 -0800 (PST)
Received: from DESKTOP-OL07BOP.localdomain ([87.116.177.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e0354sm12393143f8f.41.2026.12.20.13.20.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 13:20:35 -0800 (PST)
From: Hristos Nenkov <nenkov2004@gmail.com>
To: dakr@kernel.org,
	xinmengs@nvidia.com,
	alex@shazbot.org,
	ojeda@kernel.org
Cc: rust-for-linux@vger.kernel.org,
	kvm@vger.kernel.org
Subject: [PATCH] rust: vfio: test PCI position updates across a failed user copy
Date: Sun, 20 Dec 2026 22:20:17 +0100
Message-ID: <20261220212017.367513-1-nenkov2004@gmail.com>
X-Mailer: git-send-email 2.43.0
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

A variant driver can finish a device read before copying data back to
userspace. The temporary file position must be discarded on a copy
fault. Otherwise a retry starts at the wrong byte.

Exercise Position::with_temporary() by advancing the candidate offset,
returning EFAULT and retrying the operation. Check the error, the
successful byte count and the caller's position on both paths.

Also check the last byte of one region and the first byte of the next.
Both tests use an ordinary file position and need no VFIO hardware.

Signed-off-by: Hristos Nenkov <nenkov2004@gmail.com>
---
Test sources: linux-next next-20261218 (1c7085b7b1c1)
KUnit on x86_64 QEMU, rust_kernel_vfio_pci, 2 passed, 0 skipped.
position_region_boundary and position_retry_after_copy_fault.

OpenAI Codex assisted with source review, drafting the regression
test, commit message and local validation scripts. The request was
to identify missing coverage and check for prior submissions.

Checked rustfmt on vfio/pci.rs and built rust/kernel.o with CLIPPY=1.

diff --git a/rust/kernel/Kconfig.test b/rust/kernel/Kconfig.test
index a5ca43c08c40ab9bba04cb98d79a36b61105fe64..790b8ec93c551714609dce83f716946f00c017eb 100644
--- a/rust/kernel/Kconfig.test
+++ b/rust/kernel/Kconfig.test
@@ -115,6 +115,18 @@ config RUST_BUG_KUNIT_TEST
 
 	  If unsure, say N.
 
+config RUST_VFIO_PCI_KUNIT_TEST
+	bool "KUnit tests for the Rust VFIO PCI API" if !KUNIT_ALL_TESTS
+	depends on RUST_VFIO_PCI_ABSTRACTIONS
+	default KUNIT_ALL_TESTS
+	help
+	  Test region decoding at the boundary between two VFIO PCI
+	  regions. Check that the file position is preserved when an
+	  operation fails and advances once on a successful retry.
+	  These tests do not require a physical PCI device.
+
+	  If unsure, say N.
+
 config RUST_TIME_KUNIT_TEST
 	bool "KUnit tests for the Rust time API" if !KUNIT_ALL_TESTS
 	default KUNIT_ALL_TESTS
diff --git a/rust/kernel/vfio/pci.rs b/rust/kernel/vfio/pci.rs
index af9f6a3d48d8bb0f0549d4b349d30819e3638cc0..d2c89c86bb69a7692bb73682cb43e54fcebc39e5 100644
--- a/rust/kernel/vfio/pci.rs
+++ b/rust/kernel/vfio/pci.rs
@@ -888,3 +888,47 @@ impl<T: Operations> PinnedDrop for Registration<'_, T> {
         };
     }
 }
+
+#[cfg(CONFIG_RUST_VFIO_PCI_KUNIT_TEST)]
+#[macros::kunit_tests(rust_kernel_vfio_pci)]
+mod tests {
+    use super::*;
+
+    const REGION_SIZE: i64 = 1 << bindings::VFIO_PCI_OFFSET_SHIFT;
+
+    #[test]
+    fn position_region_boundary() {
+        let mut raw = 2 * REGION_SIZE - 1;
+        let pos = Position { raw: &mut raw };
+
+        assert_eq!(pos.region_index(), 1);
+        assert_eq!(pos.region_offset(), REGION_SIZE as u64 - 1);
+
+        *pos.raw += 1;
+        assert_eq!(pos.region_index(), 2);
+        assert_eq!(pos.region_offset(), 0);
+    }
+
+    #[test]
+    fn position_retry_after_copy_fault() {
+        let start = REGION_SIZE + 7;
+        let mut raw = start;
+        let mut pos = Position { raw: &mut raw };
+
+        // The device read advanced the temporary position, but the user copy failed.
+        let failed: Result<usize> = pos.with_temporary(|next| {
+            *next.raw += 4;
+            Err(EFAULT)
+        });
+        assert_eq!(failed, Err(EFAULT));
+        assert_eq!(*pos.raw, start);
+
+        // A successful retry must account for the bytes exactly once.
+        let retry = pos.with_temporary(|next| {
+            *next.raw += 4;
+            Ok(4usize)
+        });
+        assert_eq!(retry, Ok(4));
+        assert_eq!(*pos.raw, start + 4);
+    }
+}
