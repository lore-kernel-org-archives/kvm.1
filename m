Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798145759;
	b=RWpNrl0dyQX4mrrApTpgvrNlwV6XkMGZ/1cEsRbLRJVJQJEZioDfGUxv5NVv6PteFxrC
	 /JL77VrpDXdoe8a36Vf9AW/oivpycRPqL6TrHxT/s4FsD5c33Kd3MSICUCz2asfwEPC6A
	 cuB8st9eoTWmKBNfqum/kp6OQeV2ZQbMPDkFWEszIvL5GS8kibILQjZ8AbfgGPq/GK0d0
	 AD6MPyFQwKOcrMW/5usBpivDqz04qA82czyIq7LU/3lyEr1B5nnVWZt4h3KIUa3n7WJpd
	 eBEUb6/6+IMlluFox448mkGYD8Sd6x42TFw8bJDGcKVix7vt17P6N4k7VcjEbnLM0pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798145759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SzSWW+8cArooKh6rSEmZx/K8tP5XrHVLiTrj8D46XNI=;
	b=KwRBNa/3QMDWzBVOVABh3JFnc8t7P2Mu0oVAD2mAH0FO04J45yzwvEVHqLmL65QxYAyB
	 oSbDqG5NihQbzeP41S9pmeSs+ZNM0tjmIQquoFmQf1abqXqAdFw4xKMBlw+rx9D9z5Vcw
	 E+setSQ/79ycwxp5iB9ipbe9+t+ddWWoa8K2rnEfVg1iVlyOa8CYyk8nh8yiTUUEKARlB
	 n+gCRbiaOzOWqPD7ggMWB/IuzG5eFyTPfjuivRctOvjEb2ZvxDbR06b8vZBU4E/7w0T4X
	 ixsbowx7PHTFcl9Yj+cHF6MAwPCmzCc42Z9cDyokJdUSmwHgeEkoZXTD/WmTF2n3JlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Io/19gvn";
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 481A6606A696
	for <kvm@vger.kernel.org>; Thu, 24 Dec 2026 20:55:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 481A6606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Io/19gvn
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4efce145bdbso1818181f8f.0
        for <kvm@vger.kernel.org>; Thu, 24 Dec 2026 12:55:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798145758; x=1798750558; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SzSWW+8cArooKh6rSEmZx/K8tP5XrHVLiTrj8D46XNI=;
        b=Io/19gvntNzRnbD8BX9ax+WnZ6xHISkzNgWVLAyq2Tieg7GA9WQgoYekQ+d7Obx5wR
         zI/APEe9tBD/A4xkypnp3vw49msSuc7jHZ3SKKDj0jDSfEdz+BGKusFl1UB8nTEhMdOw
         liWWeoYg+yxAhOc6d0hT7DRyCUKrk8eO1Z2cGx1+qcguCD7ud6OzcddIcZ5+x4PUbeQL
         RXH4ZEcDuGuOourcE284mWoOMYVoHiqqjCnZcB4QsktuaFtS5aAmetFDKTwvJV/psjS/
         Jvuc20DrC1+Yz+JL4UoPAfLk3HpuvXRXYeYAwXec95nTWAJs8fccqFVhEzpfIjEfrbPG
         0XHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798145758; x=1798750558;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SzSWW+8cArooKh6rSEmZx/K8tP5XrHVLiTrj8D46XNI=;
        b=Uj+gWmR3ePYIgOdCtEwVvddPfO2fYDBaM2xoNOiXecg09TTYYdbD7nmGfUlQfL98M8
         Axzy2Gs/HtVQkMLOBEpIxM2K/mMvquAnM62rxhediB0lMeSDubdslqfG/9yeAIFBqMad
         jYaotHdrt6Ar6gT3TIIo6eWUaBXmVuTEopxLz1C8RMhLf6g/ksmhZ4deoFwGsl7uUu8o
         BOAn21zPippizfahaQmCRkOXN2hHCJUg2a/nK+4qZF55z2fr6n0eaMw5YW8SSbMyBM/2
         zokQRVol4Q5/1GZaQcFt3IB3ZX5v3dCFAV2Bzut42pjX+Yx1e0DREw+ziYAM1W3S3oi0
         PI8g==
X-Forwarded-Encrypted: i=1; AL+hErEWYhO+Tv9TAEMd72A8+Bayy6Jxc9W90CsBfQ4xhYQKHOjqnQ65t2bmLbr9kYMBVPWMl8o=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEiK/ojti1R+EaU1+P4t4V07sliynMkO3+9GtLoWAckAPhZLM0
	oQhhrY9AAgVu/xguwJx1rmBzsC47mF1nMXrYuQKWpoFmKXmdujy2CpbJ
X-Gm-Gg: AZFdTZcUOlyi5xFUUnn39iXujo95D6yVIYSpDzSD4B5sBnfAEhcDegbumvFODCICR/i
	x9zIfxt/naVVMBUzmyc+4+QP3YyRPIPiCbGMWOYs1/SpraJZdAHhj8Dh56kg2DhiKsZtgAWDptF
	bsrgZqM2zryvaPZyP4vpPldpzax40okiIPPcKxEwB2fh2nxTuwISfmStFhWk2V/E07A9rEAKhrk
	vW06bD1iyPnG48T4x3XxhVQYLqHvwC4+qsZdyKIYuylwGPTOCjN5W6PkElFx/MyRNRchvJPduVN
	B+d1hFtb5Cg0rEC+9vycFnx8tfAb+yacFdtnKDEhy7kSQyUXvdnAhyz1BFoLiyV9Cv12Bi4gzN6
	MIXw/tbrDS0c1WCgdoa6/izmidielQOrhS9fhHqB02nEpzGjr4vn9gt48LW0Lqg3iR2rhNvRjP2
	pa6fToghmKX6VnjMTL43N2CqbCUwU14IBqdXsyCjkj1OQFxx4SvbXF0eRJcIEBub9c/sZzQe0vO
	BUxQWp7r5+DphhZ4I+gIUC3ssaIZvkS8Zsp0iLoutu+tebCwFMfCL1sR0liW17JiNbmoobnFlmy
	Luepq/8YNl50zWkby3GvZGPWAvOpPLi7a9IcaE/ZOEdW7WG2GWlrc0DSeboZcLYbDDCZDKVPKxs
	Zn0aFW3bSrea1hZJ0mGUSY3BgZxzcmx3uRpeXLauK0Z5waZRswFIzYT5iYK2SIiH22TiFAMWT05
	fxAhMNTYwQeAjKm1RDWM4fYBsyrIgkCV8DkjcytxvlPBJGNPKRI2UJw7HWI8JjjNJOvp3NWXjGh
	jM=
X-Received: by 2002:a05:6000:2381:b0:4ef:855a:4eb2 with SMTP id ffacd0b85a97d-4effb7a5c47mr17610772f8f.2.1798145757724;
        Thu, 24 Dec 2026 12:55:57 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-28cc-b446-46e9-8104.ipv6.o2.cz. [2a00:1028:8388:a84e:28cc:b446:46e9:8104])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm19283151f8f.15.2026.12.24.12.55.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 12:55:57 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Anatolij Gustschin <agust@denx.de>,
	David Howells <dhowells@redhat.com>,
	Scott Wood <oss@buserror.net>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	linuxppc-dev@lists.ozlabs.org,
	kvm@vger.kernel.org,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 3/4] powerpc/barrier: Include asm/synch.h for LWSYNC
Date: Thu, 24 Dec 2026 21:55:51 +0100
Message-ID: <20261224205552.40369-4-pepe.schlehofer@gmail.com>
In-Reply-To: <20261224205552.40369-1-pepe.schlehofer@gmail.com>
References: <20261224205552.40369-1-pepe.schlehofer@gmail.com>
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

asm/barrier.h uses LWSYNC, but it does not include asm/synch.h, which
defines it. Before barrier.h was split off, asm/system.h got that header
through linux/kernel.h. When linux/list.h is included before
asm/synch.h, list_empty_careful() passes the word LWSYNC to the
assembler.

GNU as takes it as the name of an instruction, and for e500 it turns it
into sync, so this works with GCC. The LLVM assembler makes a real lwsync
of it. The e500v1 and e500v2 cores do not have that instruction, and a
kernel built with clang stops early in the boot on a P2020:

  Oops: Exception in kernel mode, sig: 4 [#1]

The instruction is in finish_swait(). QEMU executes lwsync on these
cores, so the crash does not show there.

With GCC, e500v1 and e500v2 still get a sync in these places, now with an
entry in the table of lwsync fixups like the other barriers. Other 32-bit
kernels now use the same instruction here as in their other barriers.

Fixes: ae3a197e3d0b ("Disintegrate asm/system.h for PowerPC")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/powerpc/include/asm/barrier.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/powerpc/include/asm/barrier.h b/arch/powerpc/include/asm/barrier.h
index 9d2f612cf..ec9a3719f 100644
--- a/arch/powerpc/include/asm/barrier.h
+++ b/arch/powerpc/include/asm/barrier.h
@@ -9,6 +9,7 @@
 
 #ifndef __ASSEMBLER__
 #include <asm/ppc-opcode.h>
+#include <asm/synch.h>
 #endif
 
 /*
-- 
2.54.0 (Apple Git-157)

