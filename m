Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807466;
	b=AyD6ZybY/jrxKvbPBL7rf2Pj7/3gOKqHr7j556E2KHrFRabK6e0tditBPVqYjccuKpag
	 FH6vNBmMo3zeFb+XLm1MEoqKEBk3llqXy2NqhFaETm51ydl+hTbiDOZKHty0jkBDkOGEY
	 DwvdLQZjG/mYk24SmRWsd23ze65XQVAoHsIkRReZkUNPWW7thAm+cbEyG/4XIuEjtK6Gz
	 oV5W3Xm5NoudZJSVvy9aip4ccR2wNON+DILbmMCkhIwV82F4X+6fv366rJ//BbIplED6a
	 szm9e+Bs9CAz2t/CJCCh3QKje4aw2RWt3ZQuQD1W98x5Gnhrg6Li/HAvbLA1SG99HtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yYIjyygIY/QwpAXQkMexRPNEZ+UwuDW/92GJAz+Vno0=;
	b=zJ9NIi7CNSsb/6ztc9mirrNh/++Vej8ntWmrIcrj7y94YBr+x+9f3+wybta6GePJFujj
	 OmBBKf+yrBjGT8SUtG1XajSi6qmXKq6bPxdL6rfFlUrzmFiX4eAJ0vGdvqhiA9Ipdsppj
	 ffEflV7AhUf0IRDe32fI1UT8a6gRbuKesYYYgVLiizzDgKmcOg+3dkL7tXK7oyNazOLN3
	 1sbXREi5NZf4vkXYJsTc9Rov+UMmnQNgXUqtEluxUXrzzEFAXmDTXlVzGsFuflsXkMod5
	 KoaC/+A32wbPnaBVGjD0H5TYd8boOPB+UNruGsZamJFIpRZ8HGb+ckKJwT/V/4Eu5sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yzoBM1Sm;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A3D9606A334
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 09:11:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A3D9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yzoBM1Sm
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-387486ad5abso1328255eec.0
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 01:11:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796807465; x=1797412265; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yYIjyygIY/QwpAXQkMexRPNEZ+UwuDW/92GJAz+Vno0=;
        b=yzoBM1SmT33HzYKhlPIFIzjusBtWYQPa5WY/UQJ2rXkFWn02SSEKgXDJ7O5euOleKz
         HTAJHKYNYsq7HVdWB+wYuChQ3WOMGBkH276XCngxAGE2z8C9Zg1aYDOhgAi85RIypdSQ
         GUH4NkB+3gVG3NQRypzzg88Alk62fOWhLJVJdCI+FarArpZRz4+Msnurhp51f/hME3ue
         DXTDF+wGY9QmihEme+JbZpi+nBYCpXELRBkJUTVhRVe+HxHeMw0+2kjIVZTxKLZ8L4XA
         WHJPbaFM6a5/4hPJxNfprXZRGZQmXfkqIVzxdc+LT/3p8EH7GEtq8kS+/mBHxkePuCmh
         Ps5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807465; x=1797412265;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yYIjyygIY/QwpAXQkMexRPNEZ+UwuDW/92GJAz+Vno0=;
        b=sCUNu0Qjnzu4IE2UzP7M6wKFUjzpq7iubI3tPX2oisl5fwi6CBmTJjavFfFWDeyslm
         FhIwBq4q995Wxm3lp4eAVEL/JXbTNR5ArL0VqkDoksbfkpyfKK8yhRj9X3Cjuh4L+Uma
         Q6ZcYzv3ZVTNoTp44eVi6Q67JRY4uFzdJpYc6NvczomBfla/92aNWXJSg5sS+GYUPU7u
         AeaqLV+PZOH0RI9j/iJ8Vi1cseIpAN50QmMa4GJTqw1jVQTSObYTrQmXugqhyhT2HRnT
         ZjlSp3Cu6i1/4q24hadMYer2PmSrUfcr+qDyH1b0G394P22UHuEtrygj3bVHMrEFioJJ
         C6Ow==
X-Forwarded-Encrypted: i=1; AL+hErEISNlUGrPwrCuKGxVkBhTZQzziFGEgRcyPNyDd9xcwB40QABDWGS0ZTA3XJ8gwJtOqugY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCaFDvGqBTSGZ3V8YU/9y+2eE40yakDkLGeV6cS/psOBcoPaXF
	nDPPbPjVofMKKdx6UJYu6XrNQhbpcLE6myHJq8eojSzVl8bvR6dx0O+/
X-Gm-Gg: AZFdTZda6t3/wZJCQHGWaD+iExkLG6g3UR3R5jUNKj8L8xUIsesxUZcC7PLXzM0rjhC
	+elJ8hrZPnu3n0ViVi5KGVcmzAxj7E/ZTwxM0UfSBVOZ2jHzac8HAdTdyj28knClQsoiPUI26JG
	yD98shtP6R4Z+FCr3yBdr1Cv5+qp4O6l8ZBrfx58sn9k+ow5ulnbpGTXa9I4t/OgXsJrmvSAlvI
	Whu0KyhW8/09D3Yyx5Wu2pkbGobCs7+Cg9gKD69D2fO9uBdYp6hH+l04jjEWogAYysw6tPaVK83
	nAv9q9lRcvkPoSlnRY6eI5V3fsTWC6pPHSbWziuiMNxGUpS/Wp69xJwCMeJTWTzrQC7gSFgmTpU
	Trk86WClqtGSzFY3qIOZQSEP7536whBxxtZ8O6dSOdJ7ldQvNFcotzJ60LDiZd+uV+UdNyPDdLH
	6rngDq26w99Un2MYGRa9SWGponjwf2iaCJT8/wlvS4UgRp7x1/iCz8iJ8ivHr2f93JaYdxdf4fN
	Jp2S8hEUjvKjwpq1cEy37/6bf9k6vLeQ9dfDzfHvkucahfk8YfHuYlS6cAKKgtPVpI0S2Kl2IM1
	8WVz3uEz53w3rXzsnNb8UsI9MLGaJ5WGZwnkkyCO6w==
X-Received: by 2002:a05:7301:1929:b0:389:a95f:28ed with SMTP id 5a478bee46e88-389bc560537mr2045288eec.11.1796807464722;
        Wed, 09 Dec 2026 01:11:04 -0800 (PST)
Received: from 10-86-26-218.ban-spse ([165.204.217.251])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef97905sm5920891eec.16.2026.12.09.01.11.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:11:04 -0800 (PST)
From: Gokul K <gokul02k@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	kvm@vger.kernel.org
Cc: Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	Peter Gonda <pgonda@google.com>,
	Jing Zhang <jingzhangos@google.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/3] KVM: selftests: Close the SEV fd opened for each KVM_SEV_INIT2 ioctl
Date: Wed,  9 Dec 2026 14:38:58 +0530
Message-ID: <20261209090859.205245-3-gokul02k@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261209090859.205245-1-gokul02k@gmail.com>
References: <20261209090859.205245-1-gokul02k@gmail.com>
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


