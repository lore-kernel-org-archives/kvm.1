Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798288765;
	b=Tr3/8Gf7QmSPjZxFPEJ8Pz8QEcJveJwOPcDVd9kVEh/BIY1LtcGEuK0E1GyXrpPVsflL
	 3mYsiKHQejsVa42dfB6HymnRHMtL4I5JwLyeXfo9X6Zi3vElQGHY7wuYCQNg6BRIHCraY
	 BJO/4eN11b8Wm4LFCfRhMRXx6ZcqlrmMq7hmkVtgM1KgqQH+2Hm0m8uvtWzNCzmgiaKQd
	 B2MtA2Uy6whzIUFTz/JGfbKbyTucPG11MNMSQLx9Rflui9/MIW1VUhy47w2CVGRWYebJD
	 8ERnBij3EkCT5GmOXnJkyeBDmEGz+pO84dQb8LCKhD65cpwf83SC/sEz00BLWG/ZfYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798288765;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=6oXjTukiNCQpZbrutxbotbR83IjRaZZvpw978F3YYYk=;
	b=hHEyKOVBxNgTyopXh+qs8vmJ8fjP7944vYeCfGWsQWQSeEbItcTeL7VgZCzhA9GC/L4R
	 yVLWYQ0i6WR9ggkRxExJl77VHEO6qvh24dtOqKKvhZ/mdc4YIGNnF72+ZxpdSgGTnDJ5n
	 ukVWAohmGLnnd0NaUyBHaMjKvhARNesMeuOQXKLE/CimpNqtJ6Ob4CuYQy8tM1IUY3kbI
	 tZkTrTcPzeQs6QWd4rBl98TMMn6Dh2AOv1Yj3UWPWHcQdrXGPGH/96+VN+lRKUJlL6n2h
	 yyfmMXtJATUQCfI2WgE4oULQEtlZB00fDRik+zlVOcRBh6vR5LwwElQCSOZGqd7oVvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PaUB9uS5;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05137606A31F
	for <kvm@vger.kernel.org>; Sat, 26 Dec 2026 12:39:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05137606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PaUB9uS5
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b53c453402so510137a91.3
        for <kvm@vger.kernel.org>; Sat, 26 Dec 2026 04:39:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798288764; x=1798893564; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6oXjTukiNCQpZbrutxbotbR83IjRaZZvpw978F3YYYk=;
        b=PaUB9uS5UgUrH7qQVJNgaUcTbJCFxxW37ReDD5qpsFLpUsgBw7JAAGmX1TMWYwJ8Rz
         Bjt/3ZcrV8BRUwMfKfJkeoGP6lBfkgWEBAEQOVzvLWzvPI3S3+5kYDTbDKEp0J1Le+QL
         HxLpDFu2Yfu4hiPqq51k07MWwm6TGYAWtnBb2zOx2re0h4lzYaqQH0cYthtvJQRSgYh4
         S2hvP/PIOZciksAzkF83E3KgUPGrJcYN1YzNqMfFaJF9ecvD/j+G3mXMokrYPam0VuDW
         ZV4Y+AAs6MxXelORgU2WjazCkvLZlmOCgGeakv0q1elgtEf+NiYz567GXg6UB5DjuXkp
         nuWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798288764; x=1798893564;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6oXjTukiNCQpZbrutxbotbR83IjRaZZvpw978F3YYYk=;
        b=kutBMdX02VUKSaQT2UfYcENzDURcGArb6HSLVbVjHBaLK26McJuLAVXZQ7jj4wQCJr
         l84S9UhVrJOzHzGso0dBPGXqlPtfQo36hqLUFU5SwqNRrQdejFpmkjQbYjxBpH/4QSYN
         bZSqb6eLFn7IL61sKYT9fGtg53ub6oaBAQ4tKAaCH+Hl2MfJDy+cmwMbfT1Qkqt4iMVL
         1gD3YfWJhQVFeDO+8hCMkF7gNi00ZjbrgGUMt4jxOFzRnq1JV/6WebrF1mqmJhl2uS0f
         bTvRleATii9gS+cy3UrK+0URYYcMvX4j5GP2K5ik4yy4VLVPExjPz+6x2+to2gXWiqRl
         mMvQ==
X-Gm-Message-State: AB4q+uFjRb1MZHutzcg3ZhwBNdXn0MNMAtKFitobuBtNZZu8WP4t2hBT
	AVsCrerjxJqBewvGWYTX1vuPNx/TCYaAcrEkmyN//oWWCVvSpkGUAppQ
X-Gm-Gg: AZFdTZd+1z/9JG/OngUjRErctAf3ryzpN7VcrbsC7I2uoGtOoBGRbZ+qNKIhRsi1xN/
	Wm9k+Ivs0yTnbGUHsDP5SYXdAR6EIG4Hah7c3RisvSTckkC3X5zRqPdNv1UQl2EyUmf0WFl4/Lx
	UP8xYruOqSPtnUYY0OLx30SLE6IwEi/1odzN3ASqW8rGY4jDcGKN5FGFzKNlpfsw3/NzTrdNfI9
	xRKn09NGGPn8auYVvK2oja00fsUtS/dYrK+wEO4qobdQ6LN3UBuQdn0j2K8NqbRUP75TeVwDcxk
	no/EeFCNwik71Wr+yxtoLrj8dUKDCfmNa3uJgwzAx3td9Gm/zdIfEz78jczlgRsXclxEYgHzOSU
	QPoTYCDkx2q7K1tGoQb4oQ80x9Pubq4E1wROar5aHWpb5tKAzci5aVlVVU6mdXYvewq/p0jFlII
	S8VBQ/q6dBVk6IqtXe2EcmJgkjQoLFYnCil5A7LUWI7q/Vg4zW8vx3YFhEC6jrSLcxLHaNBMdZh
	VMr9GRgLl6o+VGxl0f28vj2yttq6TcWIan8kXJUs3IRuqSfOjR4vCDtckfK0j2gSMnO5kpS66Ze
	vMcbnbV8niHu96omRPQbBiH7MdW3ExuNSgDMO7Fkaz6oRII2FZT1EVFJrzZO7udvBG+3rOUSZBw
	6
X-Received: by 2002:a17:90b:4b89:b0:3b0:9e2c:9b55 with SMTP id 98e67ed59e1d1-3bbbaf64feamr20562990a91.2.1798288764344;
        Sat, 26 Dec 2026 04:39:24 -0800 (PST)
Received: from localhost.localdomain ([2401:4900:8849:acab:450d:a1db:9610:ffc6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd1ef9af6sm11847905a91.1.2026.12.26.04.39.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 04:39:23 -0800 (PST)
From: Ankur Kumar Agarwal <ankur.agwl.linux@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>
Cc: kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Ankur Kumar Agarwal <ankur.agwl.linux@gmail.com>
Subject: [PATCH] KVM: selftests: Print effective kvm_max_vcpu_id after fallback
Date: Sat, 26 Dec 2026 18:09:11 +0530
Message-ID: <20261226123911.17553-1-ankur.agwl.linux@gmail.com>
X-Mailer: git-send-email 2.47.3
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

If KVM_CAP_MAX_VCPU_ID is not supported, KVM_CAP_MAX_VCPUS is used as
fallback. However, pr_info() prints kvm_max_vcpu_id before the fallback
even runs, displaying incorrect value of kvm_max_vcpu_id.

The fallback is moved before pr_info() so the effective max vCPU ID
is printed.

Signed-off-by: Ankur Kumar Agarwal <ankur.agwl.linux@gmail.com>
---
 .../testing/selftests/kvm/kvm_create_max_vcpus.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/tools/testing/selftests/kvm/kvm_create_max_vcpus.c b/tools/testing/selftests/kvm/kvm_create_max_vcpus.c
index 22279c638d06..851f97cb10ef 100644
--- a/tools/testing/selftests/kvm/kvm_create_max_vcpus.c
+++ b/tools/testing/selftests/kvm/kvm_create_max_vcpus.c
@@ -39,6 +39,14 @@ int main(int argc, char *argv[])
 	int kvm_max_vcpu_id = kvm_check_cap(KVM_CAP_MAX_VCPU_ID);
 	int kvm_max_vcpus = kvm_check_cap(KVM_CAP_MAX_VCPUS);
 
+	/*
+	 * Upstream KVM prior to 4.8 does not support KVM_CAP_MAX_VCPU_ID.
+	 * Userspace is supposed to use KVM_CAP_MAX_VCPUS as the maximum ID
+	 * in this case.
+	 */
+	if (!kvm_max_vcpu_id)
+		kvm_max_vcpu_id = kvm_max_vcpus;
+
 	/*
 	 * PowerPC's PAPR L0 does not guarantee KVM_CAP_MAX_VCPUS when running
 	 * on pseries LPAR (nested kvm-on-powervm).
@@ -50,14 +58,6 @@ int main(int argc, char *argv[])
 
 	kvm_set_files_rlimit(kvm_max_vcpus);
 
-	/*
-	 * Upstream KVM prior to 4.8 does not support KVM_CAP_MAX_VCPU_ID.
-	 * Userspace is supposed to use KVM_CAP_MAX_VCPUS as the maximum ID
-	 * in this case.
-	 */
-	if (!kvm_max_vcpu_id)
-		kvm_max_vcpu_id = kvm_max_vcpus;
-
 	TEST_ASSERT(kvm_max_vcpu_id >= kvm_max_vcpus,
 		    "KVM_MAX_VCPU_IDS (%d) must be at least as large as KVM_MAX_VCPUS (%d).",
 		    kvm_max_vcpu_id, kvm_max_vcpus);
-- 
2.47.3

