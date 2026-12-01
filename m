Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116015;
	b=havdxDoDxsfTEfDw5FHQvo1d/aB2ldNkrPeoeRl3t1M09D0gEbO0DM/m+cUcuAq90w5k
	 6LtVpM7jZdutjh/iWifM10ohYnJZh4nK9fvSss0FGRhkiZbYVlzxawRaS0g89UzpLrVE2
	 hzBrywmN1QXb+7OoCDcAnngXNQitjKS6jjZX8QWNjTNDUW+OTx0Yz9APzNT9w6yq0ad0i
	 xO+yI5nj+WVrS2N7gFgJMzMPWxIGOG7p7fVy3iqsfdoEoc0pp5aM6hKZ0IgvHLUmyPABh
	 zx4IThf4MUhvFeROYj2zDe+a5YHRXWKK/+erOyzn598L4h4K9F9UwnQMTRfz3wEV7mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116015;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yYIjyygIY/QwpAXQkMexRPNEZ+UwuDW/92GJAz+Vno0=;
	b=AbCz1AwFseMFYJhJpa/f+M4kdeLzs3oq55iDvAZ5iyU0GaHHOMMKOuToGfEP7HuE1f1X
	 mjsXLoSg3OUM141GniMULWWqA/SOGNg/owQuGmy9F8v5/AtwBxa1NWDP5B2UloUF07KAJ
	 v/YHoD9D7PYTBOnNLsnR+AotW8NI316zhIvoqwoUfL1Vd7dQnnSBt5JHbfHlmXqSuYYny
	 DNXe3tYRdmIVxct29d/cO0OgAbQyLImlO0vR3QcLjong29fLq8gz7j99z5chCiPaUAcr9
	 +8Y9zK5hczlByocnNG6GrmZYaJ92RQ6yWibhVNApYV1JuDrYwCJESe5g6hz55ZTcM4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iNkHefkM;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 914D6606A32D
	for <kvm@vger.kernel.org>; Tue,  1 Dec 2026 09:06:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 914D6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iNkHefkM
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5b93bdc2dso2101702c88.0
        for <kvm@vger.kernel.org>; Tue, 01 Dec 2026 01:06:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796116015; x=1796720815; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yYIjyygIY/QwpAXQkMexRPNEZ+UwuDW/92GJAz+Vno0=;
        b=iNkHefkMYpqqXXjsKRqXz0hVDzsRwR9fzpZZuK/SYGtiva7rWPdJV4EKkgu8y9uc91
         C7ZhFRbrVhw0b1j3U0VmI9MvzUMP4Z+3N5YtX8mnfOPnUKol5B2ITFXYIqIWcUFrq4Bx
         yOBJqKECkb+xxHK144eX3xT2rZmrHYj92RxbdlDwxdkSnMlJQvJhDZTwiWchCvbdLRIV
         ZyLss24M5GmX4MvtmmicWX5xJxdSgSdpeI0Iyn+oEtlcu90q3iXKqQt2D/U08OsVfuhc
         MMdRYawGMha/REeWsgYVxehQLyIzj32RVQsb7p3oVPw03mogsYtZ+pD8r9ULiAi5wsCE
         Calg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116015; x=1796720815;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yYIjyygIY/QwpAXQkMexRPNEZ+UwuDW/92GJAz+Vno0=;
        b=ixCKzOMDUorvbLbyk05tKPt37x4/cyPaDQCPermQ+b9mv9QZ/iRABhADSItf5TUfO0
         XfgIyeOxivdf9tflyWXQ2Yt4m5Or4NaDbXzFTDtQkz3sV0Zcuw46D7D2Mz2G6OgIayFh
         FU7egf4qb+BeDazQWANkDFu0uf38DmKFSr6fJ/Ak+eyYzZ5YL3P+3XAgY/M0Qq2hd0o+
         w+razPP0acyJ8KbYsAVBA19fl1awE0pgP6dpDcX+GxVlYURTFwuV1GSj5fYJiUGjpeHw
         cw2DQ0KOSbAz5y7xM/CxGM9aYftjH0Uc6qmsjgHTp5O8D1v+EpHGkOzProDi+RuwEM+N
         YEtg==
X-Forwarded-Encrypted: i=1; AL+hErF7s/h27KDJAsvN4YTBEE7StABwclcji2pJYaJQPKKc2Rs5IaqNMO3vEKA+McOlVOZ9BDQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z++p9zZlZZSncLdADP3BHbMT0cH7QVa5CflYkc6AGwosiG96Z3y
	FYaK3FYqlvKn+PmHPH4z9+WzGm5lEhdTbdrx14dgPxrUDHi+xucWWuFv
X-Gm-Gg: AZFdTZdXLtjE7+JpS1/yQUVcQQLf9kvjtlyeVAiaWXX2b0Ks2SshA1Az4hrRob/qdKh
	D+LnSNAqmeqVlPiDH6IQI0oe/T8G9EMHtkjglA3d05Xe5FwTl6Y7aRf7UrBAOM85HHIleSVoKGv
	Ofpfio/pJP25Ch050T8ngbJNPWYl+xsNiNnaNwQuTtHqAEeSyc5mBn3A2MuowIw4wZLuwTthdph
	J74mORcqfd8QZAKZZFl2ZmXaj6XsGUuILJbQBl/09VF5kJPMQBtJgD/wkcgJumZueREIJDAHrsl
	L6EjHSWWw8OipFz30nnXfaqmmfJv8CuhWqhEbFEhdHiPxVi5JJJB6CSaa1pPM8FI7LsqiHk/FNo
	W2MRcmsOIpwLBmhW+NlxR2j3sUm79kv7W0qKTOr5bM5LRV6L5/yfFkgiArm3ty25sdj9zpb+gra
	x/IsQOROFxTP/teyO0oblTe9X8xEkSm27pf3eFBXfp+Wq8pCNa1aMAtbEPmrVSV8OYsOBFGwtPq
	nLGIuQxeuN7g/VDMNT9DT90cVFCRsVOPbgXLWQ6K1lTgX9XW8IjY1TRs0wf4b79QI9dZzE04BNh
	uGeOs02Hcnj9fkUtEXZe0XQvEgASkWRZmaGOzpNoTA==
X-Received: by 2002:a05:7022:3f07:b0:19a:8e3e:530e with SMTP id a92af1059eb24-1b5568650c0mr38551217c88.8.1796116014499;
        Tue, 01 Dec 2026 01:06:54 -0800 (PST)
Received: from 10-86-27-207.ban-spse ([165.204.217.251])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b562a82b3fsm103317755c88.5.2026.12.01.01.06.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:06:53 -0800 (PST)
From: Gokul K <gokul02k@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	kvm@vger.kernel.org
Cc: Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	Peter Gonda <pgonda@google.com>,
	Jing Zhang <jingzhangos@google.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/3] KVM: selftests: Close the SEV fd opened for each KVM_SEV_INIT2 ioctl
Date: Tue,  1 Dec 2026 14:36:31 +0530
Message-ID: <20261201090632.2482795-3-gokul02k@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261201090632.2482795-1-gokul02k@gmail.com>
References: <20261201090632.2482795-1-gokul02k@gmail.com>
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

__sev_ioctl() opens /dev/sev to fill in kvm_sev_cmd.sev_fd and then drops
the descriptor on the floor. open_sev_dev_path_or_exit() opens the device
afresh on every call, so the leak is one descriptor per ioctl, not one for
the test.

The test issues a lot of them. test_flags() runs 32 iterations and
test_features() runs 64, each for up to three VM types, so a machine that
supports SEV, SEV-ES and SEV-SNP gets through nearly three hundred calls.

Hold the descriptor in a local and close it once the ioctl is done. Every
other caller of open_sev_dev_path_or_exit() stores the fd in
vm->arch.sev_fd, which the previous patch makes kvm_vm_release() close;
this is the only caller that owns the fd itself.

Fixes: dfc083a181ba ("selftests: kvm: add tests for KVM_SEV_INIT2")
Signed-off-by: Gokul K <gokul02k@gmail.com>
---
 tools/testing/selftests/kvm/x86/sev_init2_tests.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/kvm/x86/sev_init2_tests.c b/tools/testing/selftests/kvm/x86/sev_init2_tests.c
index 87bff4fbb7ed..09c8d9620bd1 100644
--- a/tools/testing/selftests/kvm/x86/sev_init2_tests.c
+++ b/tools/testing/selftests/kvm/x86/sev_init2_tests.c
@@ -32,10 +32,11 @@ bool have_snp;
 
 static int __sev_ioctl(int vm_fd, int cmd_id, void *data)
 {
+	int sev_fd = open_sev_dev_path_or_exit();
 	struct kvm_sev_cmd cmd = {
 		.id = cmd_id,
 		.data = (u64)data,
-		.sev_fd = open_sev_dev_path_or_exit(),
+		.sev_fd = sev_fd,
 	};
 	int ret;
 
@@ -44,6 +45,8 @@ static int __sev_ioctl(int vm_fd, int cmd_id, void *data)
 		    "%d failed: fw error: %d\n",
 		    cmd_id, cmd.error);
 
+	kvm_free_fd(sev_fd);
+
 	return ret;
 }
 
-- 
2.54.0


