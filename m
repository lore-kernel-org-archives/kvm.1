Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798426015;
	b=NiWQ+JcFPy5haoTE/QhPBE986zx+mVf7spE7uFsPel9MlJsHcir1EbJjy58i5rUOX0Xa
	 UxoPdDxKno2nO4T72WxFW6dhKWTaMC1Z8fBMVGx6sLj2GC1gURlh7CZPYtVgdg9qOQkmr
	 2jKAXicuuFbnDiIZTWOn9qCmjsczPZXQqgb1CmfQFTOOgETOKyl82SyYQJkdtd/yqWgGL
	 8m7++SJvZ9dN9j2EC3dYIWVTml4mgTDjJQXOFlAcLHmugq3iYljV+5ttw8NABs+XHjjH5
	 xB6g4aLcfHTn4e5r6tBxzYF6CNWyYyjmKgmq2OBa15thGxJJ4qtkdSPUTvdPS9Ie7Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798426015;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R106GEv/j4DuaJ7UXYJQpRsW2mVkUOwniWkk/eGDsVk=;
	b=vETjooSN7CelsHwI+pyz95GaXN0dhwGnxSFXREedn5sg/LaQSzc6zOhvyQojIGGA67aK
	 Ym+3551v0252pKkWT89kN6fENebXy7cdmsL6/namUIuSzwrw0FnW7E+OlW/t/pEzTkOh2
	 sXjSk48YTsfGPuTre0ykToXETAALlenjxzAxcSvDSBKlfX4IHHQbzwHE4WwNR6h8jPlEm
	 G5Dtl7x5F9lmTIKuECBe99UYTBXtYcMEXtK/d34uNFtm1mtrQJKLhS7DVQKvnDx5T3vRj
	 CadxILpqE1aSwdeOXmLEiI0TxOfeqQNgy1Ahfzc8PZHqZhrVVa7WkWb46yti9Hth/rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=ZDAviLXG;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 091BB606A683
	for <kvm@vger.kernel.org>; Mon, 28 Dec 2026 02:46:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 091BB606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=ZDAviLXG
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f721f49a7eso27178015ad.1
        for <kvm@vger.kernel.org>; Sun, 27 Dec 2026 18:46:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798426014; x=1799030814; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R106GEv/j4DuaJ7UXYJQpRsW2mVkUOwniWkk/eGDsVk=;
        b=ZDAviLXGY2DIP5jpIpVx4tkfAUHrB/vE35LEtncnrj0IQdYlwnDR7+wVBV4n7a1v++
         u43h3i2sve5cMLJjm8pjXk9AiJmGBYZInl8GROSVXAEnf6JWXoL/kerU/Nd1zAADGqTp
         Y/5Fg2yrGbgzWhNmB6pghaHDT0/XktjVG204hFi8mUYohGfL3yn/bkRKQ5M7Y9E/2fH1
         SR0d3H2Izfu1bXJlyrE0yigDLHhYdzcOb8CphgAzez6ZIzF3qY+7dV09mRNj/V/oJ065
         YfE09Z7VGaQyqTaBroWusxvsCaOAiPcyerBcYTHGZ37x+JDTgGVdDM2Ocy7UgKiyK/9S
         2rtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798426014; x=1799030814;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R106GEv/j4DuaJ7UXYJQpRsW2mVkUOwniWkk/eGDsVk=;
        b=ME9hrdt6AYd+NbdwME4ABVrS9L1N5S1qiB4R+mI3Ortw0UbW3fhXtn8vhD09ixGNaG
         OE8cTSD1umJ75lq0usMlMS0SQitchJqzwtRIiqXV/UGx9Wy47s4CCUJrPJg4/PVH8++R
         PQVm1FNN+akRCNbZ+rDb+gtMo4LvllWUVQyAEmuXY8lE0vV8h2564aG8Yz69ffocrzT2
         LZFW154xCe52XDFxdfkO5GX6r/K2zeTL3qvlSef4Gs+7cMJwc3qbLrH5TqdBZ1Z2wpE3
         NkjBO58M8edGwg4Rt3ZFRu3dQKiAkahM6ipovsXOsf8m9uiimiuQM+VPho/HOl1wMHFB
         r/yQ==
X-Forwarded-Encrypted: i=1; AL+hErF7s1+kprhNvW3sgHQnznOZrZnX1A5g8nATajdL3VcR0TPKYHgRi1dpUtCMnlDlQH9Nl1I=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZVV6MOIj6azOgUPXquai+wjw7diY027Zbt29ZV8AVreEKxr1e
	Q363sFW3s4ijfQ+8SGxZ9Rz7U+pq2fYgZy4Uneu+9+mI5aR56YSPcDOs3gadbwzgM+4=
X-Gm-Gg: AZFdTZdrWdVIC3OQqXUgBl4gAsIqoPXfTs6c3P0GVoHiFTnu0hXxv8/M3z6unTrsTTG
	bZ/3z9I0AwBE4N4xSGbMkBWYlMGBXnVdlrhwcjLY0lUWXCRrm8oW86H0Jd44ijGCwhBiexmGxLN
	ziCos7sVR2H3BvFnpaMGyifWikk9Dus53bNSrHgAOmKtmZ5lkOdfaUlt2/BIbArr7BjGxyQp0xE
	zrtfnigIc4GN/l0rWRRGHTU41Xfo3r7r+/CKCr1XNvvZri7cKnxrn8+sDoBP1MB+AfNAJxMu9Bj
	kwIVTjfedJw70H2Zr+QDlI8WwyJeNILI2regaB/NW2XVelQoaDWeDfAa6mWvOCkb7EDy9nnPuLz
	ivMTjiScH2MSHJ9W+bEL3q49iJNRZkDA5uAQ5YjLoJRfYPNYwAiTJoLosrUzcieEiz13w6Tb2RS
	bjN2fYzBUyxpwGc0V82cxxvUc7piY3RdKYrTm6055ykhzIikU3pNbM6/GYrlHE2Si7VAsrUsXbG
	1bGNXKTqxc7TMv38jO16vlfFYlHRdUCzbap2MJYO/sAwEVw0q+5D2yQVAlPGOVJ6vf6Du9yf0x4
	X8myDKvSheCwVYpMfSu13va1bjAFkQkFMzXwIh1nu9AkAzPLrUhtlcZ8AFLUI3wLp+4uRt/Q9AT
	TheGqa02tLsdU5g==
X-Received: by 2002:a17:903:46c8:b0:2f5:9823:8577 with SMTP id d9443c01a7336-2f7723d951fmr144437335ad.59.1798426014284;
        Sun, 27 Dec 2026 18:46:54 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.254])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7882f4b09sm99686275ad.33.2026.12.27.18.46.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 18:46:53 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu
Cc: alex@ghiti.fr,
	anup@brainfault.org,
	atish.patra@linux.dev,
	oleg@redhat.com,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org,
	Yunhui Cui <cuiyunhui@bytedance.com>
Subject: [PATCH 1/5] riscv: fpu: Split FP state save and restore into macros
Date: Mon, 28 Dec 2026 10:46:29 +0800
Message-Id: <20261228024633.96310-2-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261228024633.96310-1-cuiyunhui@bytedance.com>
References: <20261228024633.96310-1-cuiyunhui@bytedance.com>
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

Use assembly macros for saving and restoring FP registers and fcsr so
callers can reuse the sequences with FS already enabled.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/kernel/fpu.S | 40 ++++++++++++++++++++++++++--------------
 1 file changed, 26 insertions(+), 14 deletions(-)

diff --git a/arch/riscv/kernel/fpu.S b/arch/riscv/kernel/fpu.S
index f74f6b60e347f..ae82214ac7a15 100644
--- a/arch/riscv/kernel/fpu.S
+++ b/arch/riscv/kernel/fpu.S
@@ -19,11 +19,7 @@
 #include <asm/csr.h>
 #include <asm/asm-offsets.h>
 
-SYM_FUNC_START(__fstate_save)
-	li  a2,  TASK_THREAD_F0
-	add a0, a0, a2
-	li t1, SR_FS
-	csrs CSR_STATUS, t1
+.macro fstate_save_regs
 	frcsr t0
 	fsd f0,  TASK_THREAD_F0_F0(a0)
 	fsd f1,  TASK_THREAD_F1_F0(a0)
@@ -58,16 +54,9 @@ SYM_FUNC_START(__fstate_save)
 	fsd f30, TASK_THREAD_F30_F0(a0)
 	fsd f31, TASK_THREAD_F31_F0(a0)
 	sw t0, TASK_THREAD_FCSR_F0(a0)
-	csrc CSR_STATUS, t1
-	ret
-SYM_FUNC_END(__fstate_save)
+.endm
 
-SYM_FUNC_START(__fstate_restore)
-	li  a2,  TASK_THREAD_F0
-	add a0, a0, a2
-	li t1, SR_FS
-	lw t0, TASK_THREAD_FCSR_F0(a0)
-	csrs CSR_STATUS, t1
+.macro fstate_restore_regs
 	fld f0,  TASK_THREAD_F0_F0(a0)
 	fld f1,  TASK_THREAD_F1_F0(a0)
 	fld f2,  TASK_THREAD_F2_F0(a0)
@@ -101,6 +90,29 @@ SYM_FUNC_START(__fstate_restore)
 	fld f30, TASK_THREAD_F30_F0(a0)
 	fld f31, TASK_THREAD_F31_F0(a0)
 	fscsr t0
+.endm
+
+SYM_FUNC_START(__fstate_save)
+	li  a2,  TASK_THREAD_F0
+	add a0, a0, a2
+	li t1, SR_FS
+	csrs CSR_STATUS, t1
+	fstate_save_regs
+	csrc CSR_STATUS, t1
+	ret
+SYM_FUNC_END(__fstate_save)
+
+SYM_FUNC_START(__fstate_restore)
+	li  a2,  TASK_THREAD_F0
+	add a0, a0, a2
+	li t1, SR_FS
+	/*
+	 * Keep the saved fcsr load ahead of the FS write so it can issue
+	 * without waiting for the CSR update.
+	 */
+	lw t0, TASK_THREAD_FCSR_F0(a0)
+	csrs CSR_STATUS, t1
+	fstate_restore_regs
 	csrc CSR_STATUS, t1
 	ret
 SYM_FUNC_END(__fstate_restore)
-- 
2.39.2 (Apple Git-143)

