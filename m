Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834330;
	b=2tW1m9g1m1q4xJl8EwOzFa2A45AaRpBx1a924LsS6PtxiepcxBaSnl/mhHcUJ39h6ruq
	 irgXNw21TZs37QUWqgjGzKIdXX44xrkd/rn5uW5WkboKNOij1aLlrCBaBCkFHPQVdaw8y
	 +L4d7HqOY4+pa/Rt0DYlnGuvG/1vOn1ITHSuMc2x5PWr6I2Fg+niXb7ghvWj7XFintUgL
	 7DiDsyq95/ViekgoJwlYrw+wM2+A0xFVbx4vvjeYD9PjbHcq/x6RCqwxI3FM8rxS1+pmN
	 ZxGXc6xX0A6OSbtaHnvmbZhlZi1GiR1SasiWkTLA3F86TvGwjNnLN4f65iTVg/p+CKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834330;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=XhNrP9p31QORtfaVyVITA/L9u8d4QXOKnkLc1OSoMK8=;
	b=F2j73G67kvUoYzKzdtAJRPVchLpzx+JpKr35mUHBygIXHi6n6X2dX4KKYtb84+P+jQx4
	 Pd6MnmMNvlSAl+B18n9Nwg6fKDR2vNbUqjhOIeBOngnG04O1bHYWjRIloyTQ4Josjqqvr
	 fqcEiaqlMLkxSTIAYvItDY79+BDACGCQD6KWIaO6Wo4w1RouIiJh5Bs8NUh7GVaiFrN01
	 KYDPywX92NVTlTjxSIYtwa7mroUAg7Pi7xcjpuvxkJNNELZGtaMWOj6hKNJY393KyCOf9
	 GYid+pWeVt2OPIRgvAU5/ecNA69YCHRRZ8r8gbhfNYtN+t7N5sXQT0fz3wOEP9B/rnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NEIMAqIa;
	arc=none smtp.remote-ip=209.85.215.198
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD85C60A263E
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 16:38:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD85C60A263E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NEIMAqIa
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd66551e02cso910228a12.2
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 08:38:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796834329; x=1797439129; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XhNrP9p31QORtfaVyVITA/L9u8d4QXOKnkLc1OSoMK8=;
        b=NEIMAqIayhicW3YiPVbCXmdKOc0zkAJ+NnDDW1pduD5dR/Ti7p3mkEPDDQ2kjgFkYg
         2mBtqIA2Clc0w5c1w0W04suqqHs09QAFcUWmcQR+mQeSKWmNy+LH6rUfRBb8rMycpysW
         MZrvFBdNXApdzaPwnUl+ZzTibEB3OEjT42W4Y7N/Bv+laWWY+s2GT/8qQ/lNm8Zf6Gp4
         HbESvIkAAogjiwu2D0b9Pk/4VUNABqUJp8dICdojfxs7zxdWG3rouwwR0Q1E2noNXVNs
         qwUbv7tuGvhnBruR28C+in5P6cTiwIkqdSThhbBuiXDN9LI2cMTtfMRya4DOduMllg0G
         fQtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834329; x=1797439129;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XhNrP9p31QORtfaVyVITA/L9u8d4QXOKnkLc1OSoMK8=;
        b=2FdUuUvlfU8EZtLK5bczuEbxEteeBCARHhr0auUoQvnOvq7SgDazBLkxao1KKvnatt
         e8iePB43+WswK6we5O7cBluRGqBbIQr3tlIEr9wPvCRDMfO+87Ql+ZdYuJUDKImRCyl4
         JS/cr00OuVVldWldBha6/flJPyNS5+/t/ewscvtSYLYZA3FMWTV+3KYYjrZ54Og3EwpB
         V2NOH/ZGBuvdBeKrh47FTeLpk6t36sHsK3Qga6uVL1kCW2I07FzOSOkXTdXVQWTY9T0K
         zdfk/G7JpD7n1AruwvK/F1XYvvwQBqpT0gEWptLKO82EjJMbJ3XvAi+nv5ec0mqgH3Jt
         TqUw==
X-Forwarded-Encrypted: i=1; AL+hErG1ONomEpcgFXoYqREMvEkOPWoZlhxYpmUr5Zr14ECY5fid/FZDvG1k3fO8ZWgVwBhB5cI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9zeHid3ma/RjPMA597hyYCKHl5AsyualvaZ6N/2kD+19AQx627
	rvie9aewTPQSGfRuQKIkH+gZZctRtV0QMLSO6ool3VBV6kzIk7iZB0tym9J1QyfmY+B+cyWtV99
	SGl7bRAUv8htmHgWpFdpG2Q==
X-Received: from pgaa15-n1.prod.google.com ([2002:a05:6a02:648f:10b0:cde:7fbd:d614])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:468a:b0:3e2:8f64:e4ff with SMTP id adf61e73a8af0-41c5aff5d82mr3461573637.31.1796834328899;
 Wed, 09 Dec 2026 08:38:48 -0800 (PST)
Date: Wed,  9 Dec 2026 16:38:29 +0000
In-Reply-To: <20261209163830.476066-1-jthoughton@google.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209163830.476066-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209163830.476066-10-jthoughton@google.com>
Subject: [PATCH v3 9/9] uaccess: Move the NULL mm warning out of line
From: James Houghton <jthoughton@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>
Cc: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, David Laight <david.laight.linux@gmail.com>, 
	David Hildenbrand <david@kernel.org>, Chris Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, 
	Dinh Nguyen <dinguyen@kernel.org>, Simon Schuster <schuster.simon@siemens-energy.com>, 
	David Sterba <dsterba@suse.com>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org, 
	James Houghton <jthoughton@google.com>
Content-Type: text/plain; charset="UTF-8"

uaccess_without_mm() is inlined into every user copy, including every
copy_{to,from}_user() call site on architectures that inline user copies
(such as arm, arm64, s390 and loongarch). Each inlined WARN_ON_ONCE()
adds either a __bug_table entry or an inline slowpath call.

Keep the NULL current->mm check inline, but move the warning into a
single out-of-line, __cold function, uaccess_warn_without_mm().

The trade-off is that only the first offending access in the system
warns, rather than the first one from each call site. The stack trace
still identifies the caller, and the access is refused either way.

Compared to the base of this series (vmlinux total size):

                      inline WARN_ON_ONCE()    out-of-line warning
  x86_64 (def+KVM)       +894 B (+0.002%)         +919 B (+0.002%)
  arm64  (defconfig)  +40,948 B (+0.095%)      +24,601 B (+0.057%)
  riscv  (defconfig)     +888 B (+0.004%)         +881 B (+0.004%)
  ppc64  (defconfig)   +2,836 B (+0.007%)       +2,413 B (+0.006%)
  arm    (multi_v7)   +62,832 B (+0.195%)      +18,521 B (+0.057%)
  s390   (defconfig)  +67,899 B (+0.222%)      +48,896 B (+0.160%)
  loongarch (defcfg)  +58,496 B (+0.122%)      +51,381 B (+0.107%)

This saves 44 KB on arm, 19 KB on s390, 16 KB on arm64 and 7 KB on
loongarch, while costing essentially nothing on x86_64 (+25 B), riscv
(-7 B) and ppc64 (-423 B).

Signed-off-by: James Houghton <jthoughton@google.com>
---
 include/linux/uaccess.h | 8 +++++++-
 lib/usercopy.c          | 6 ++++++
 2 files changed, 13 insertions(+), 1 deletion(-)

diff --git a/include/linux/uaccess.h b/include/linux/uaccess.h
index 067f919e4732..bb8f5a111b3f 100644
--- a/include/linux/uaccess.h
+++ b/include/linux/uaccess.h
@@ -25,9 +25,15 @@
  * that keeps user addresses belonging to a specific mm must check
  * current->mm against that mm itself (see e.g. KVM's kvm->mm checks).
  */
+void __cold uaccess_warn_without_mm(void);
+
 static __always_inline bool uaccess_without_mm(void)
 {
-	return WARN_ON_ONCE(!current->mm);
+	if (likely(current->mm))
+		return false;
+	/* Warn out of line to keep inlined user copies small. */
+	uaccess_warn_without_mm();
+	return true;
 }
 
 /*
diff --git a/lib/usercopy.c b/lib/usercopy.c
index 9146c729c47a..3d547ecb74df 100644
--- a/lib/usercopy.c
+++ b/lib/usercopy.c
@@ -26,6 +26,12 @@ unsigned long _copy_to_user(void __user *to, const void *from, unsigned long n)
 EXPORT_SYMBOL(_copy_to_user);
 #endif
 
+void __cold uaccess_warn_without_mm(void)
+{
+	WARN_ON_ONCE(1);
+}
+EXPORT_SYMBOL(uaccess_warn_without_mm);
+
 /**
  * check_zeroed_user: check if a userspace buffer only contains zero bytes
  * @from: Source address, in userspace.
-- 
2.56.1.987.g2ec0ab4260-goog

