Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798319975;
	b=ZQ0Nr9UnxccURUignKMKPytWB2Wufe2FYkptvSxKQWWjHkvZFGToQs8auiH1kfguP8dy
	 yRV5G1VdPYEnCyLlVLn3/p1BCXBSsMrBpWSGyN1fdjUz3h719c1FHlAhT2w057egYNjTJ
	 /aNmarG0EDMXzn7BGu2f05FvU9upYeRPf1gPPg4aRLRGPULQgugoarWr5qo+xLBOI1+Li
	 Blfez6LpfF7zr/cooWo9USSAaomS5fNX6KKgtIdJnKq26KUwzK18viqMjP2GW3mlQjheE
	 PYlN4TXehjCRN+uPEOGycXX8Gb2ylQnaKoSeLXa2fDhVSteewci2AmdJSbSdZPWy6jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798319975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=qJwIyt9OOO3DlLGo3Hm5f3gTNmOgkkzake//x6C+6A0=;
	b=Cqe6/u2XNLZQzRddermxvGoKTox2+mmFsTz3uOevuh6iAGMuq9bVP2b9XNwaGWW8sdbc
	 v99HowfKZJaccpBxibiI7Wp6EYxKsPHlQ2qYK1hApQfoKnQD48FaIkDzXI1FrivLv7b30
	 eY4ilQY0qmx0qYFpxO1vgotAXEnP8jOyuJfeQRsyZmpsO/spSCfMeyKNa0wc+r+B3qyAa
	 zTRqq5DuA0epGIe5efPYtZKWEhOF+Z9IjE7WtbjsUHaGxlGnX3vUINnihSfMik5SQnAhV
	 FyJOj9rTffb7RLj/knQ1xMc2DsAHJcu44XmAp0EjAdK5PnvjjpTtj5Wfj9d6lqcISoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="fRNNMal/";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED710606A31F
	for <kvm@vger.kernel.org>; Sat, 26 Dec 2026 21:19:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED710606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fRNNMal/
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso32244695e9.0
        for <kvm@vger.kernel.org>; Sat, 26 Dec 2026 13:19:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798319973; x=1798924773; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qJwIyt9OOO3DlLGo3Hm5f3gTNmOgkkzake//x6C+6A0=;
        b=fRNNMal/ONmz+Ri2e0pYxQQd/I5//Otk/TWqSU0wdeWM9qZik5hRc3GQCyOE1YOL/2
         Rou0/H/3OOzDWVBb0JpHVaf7uA+4Csl6RbmXGdjT/5aW99Aw6ce7kRB9oWlBD0qEV+V9
         SnBTa8M1tm8gatVoTA/jCI4ce2QzwN0l3yjsTxkghpXffLHXq+xrrkb2o8gD1hAlURqP
         eAjOYspOYrDAqag3fyGgIGZ+rH+IQZZTn8jkJWr69bH24FZ5PFJDzvkerIIhb2AHKBub
         xz67HbHIPHyT2UPnWugVsMYxsP2vZ3BbJeIpGaYdoft8B5T3T5zFkOFKORGU5GsQLDXu
         +zcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798319973; x=1798924773;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qJwIyt9OOO3DlLGo3Hm5f3gTNmOgkkzake//x6C+6A0=;
        b=R+jXxyqib5nr8JDXOzhiNj0OEGbA4WUfD5YHZUOyUjKOaShLJzjPREm0VCd4S/0Jgl
         34NSyEMncV7HLPaKeJUVL0CMSlKvOCU12Jkyg/K3NC3+S/rs8HDmeRmIhcS4Z5N7zQTP
         aXbwL9Dx3vuIe832tH3tJz9pYT27GnG5Pjox9QrHzuPy79akxeB+yO4f1YpgTcQe40Q4
         du64i6bZthBpayk6wLIy+XtUUm+bcUkraTxIlIakgZOdn9I+aul7ViX7x2RfkmaEU3YJ
         WZb/rIUchJ64Iae+PQ85fGk4mSdu7uXURTakMpiOuRqKpJIn3RIKwQtJzxjJk5jOMi2Q
         jgNQ==
X-Gm-Message-State: AB4q+uEGLi2+USlD5RBqEOXKR3Q83KtLnmhhjsRAhJA/wsg+qNJxUsSY
	Gi9gZdIrahPKVYiMtFbFeN5pHLxIK7VUIRHf2Xrslt0gfkUK7RI2FhAs
X-Gm-Gg: AZFdTZeU67GYQB/+ZsvKzKrGbEGD9XmZG6Ux/pqnSUnGGWnHW0eJcUTCSH6zy+RSBOS
	mQF21XjK1p7LNQ8kbKR6of3tVcgu+8uvcZYz5I5heb6xna78VpwC12GBC3u9nzo2a4/q/EgSwxE
	d3ZeoLkSSP9U4x6RDaUO14bI516Kv3aZDsEXL7Lze2bZTunO+HNFyru1AdGOQk9gGjTHAipTAee
	h5eF8x+keOLCVV8qDVS9Jox7qUVsoWA8lZqDSRckbXLH7lo6CkL8KDqOt2jSSbjEyHPuT4DY9WM
	ZuEV4IMLbftHMEMQDyB6AXcFqBdprT21zXLwq2Jtg7NV+7+aV0a3hw1PXkS8oHUTDPHQ2zcYx/g
	iqGEZWWaYE1l3a0r9HxqDXP3ZTW+eHiziufmc3PnL5ExQQTJLcdmQSojiNlBDqnwMUMRKuw5179
	OXZ3tjRfeGmXJGuh0Kwjmr5TEUwPTP7dqqRTIE4YutqONQd3Ptopusp2BAIBca1EuUksbXQtfGs
	zftkfrbuD9UPPKw3cxROtycoq6tSIlL5txqMW6hiyW07W3zsj6zsmkBcwf7ikJ4lDdHr9b86eUM
	r8wj8ULnZp3w5LnxubS2PhM8tOoGJoBdl2K0Ku73x1HuJ6TMlTH4NN9XfRX+u9I7QcMxoBRy0oi
	mLWWwwW8RnfKHH70UPwZDQeqn5r/KRlM=
X-Received: by 2002:a05:600d:6507:10b0:4bd:b035:9cc4 with SMTP id 5b1f17b1804b1-4bdcf85c89amr165458305e9.1.1798319972983;
        Sat, 26 Dec 2026 13:19:32 -0800 (PST)
Received: from localhost.localdomain (93-38-67-64.ip69.fastwebnet.it. [93.38.67.64])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef133a58cesm50850549f8f.17.2026.12.26.13.19.32
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 13:19:32 -0800 (PST)
From: Guido Iaquinti <guido.iaquinti@gmail.com>
To: seanjc@google.com,
	pbonzini@redhat.com
Cc: kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Guido Iaquinti <guido.iaquinti@gmail.com>
Subject: [PATCH 0/2] KVM: x86/mmu: Fix shadowing of nested NPT PAE PDPTEs
Date: Sat, 26 Dec 2026 22:19:22 +0100
Message-ID: <20261226211924.49393-1-guido.iaquinti@gmail.com>
X-Mailer: git-send-email 2.98.0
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

If L1's nested page tables use PAE paging, KVM reads the nested PDPTEs
from guest memory on every walk, but loads the PAE roots that shadow them
only once, and checks neither for reserved bits.  If a walk and the PAE
root it ends up in disagree, FNAME(fetch) hits its KVM_BUG_ON().

Patch 1 checks nested PDPTEs for reserved bits, both in the walker and when
loading the PAE roots.  Patch 2 reloads the roots and retries the fault if
the PAE root doesn't shadow the page directory used by the walk.  Patch 2
depends on patch 1: without it, a PDPTE with reserved bits is never
shadowed but is still used by the walker, and the fault would be retried
indefinitely.

Found with property-based testing (an AI coding assistant wrote the
tests and these patches), in an x86_64 guest running KVM on QEMU TCG with
an emulated AMD CPU (SVM and NPT). Tested there with an L1 that uses
PAE nested page tables.  Before patch 1, a nested PDPTE with reserved bits
is used for translation, or hits the KVM_BUG_ON() if any of bits 63:52 is
set; after it, L1 gets a #NPF with PFERR_RSVD_MASK.  Before patch 2, a
nested PDPTE that becomes present while L2 runs hits the KVM_BUG_ON(), and
one that is pointed at another page directory makes a shadow page shared
by another PAE root translate through the new page directory; after it,
both translate as expected.  KVM selftests show no regressions with npt=1
and npt=0, and emulator tests for a PAE guest on shadow paging
(npt=0) pass as before.  Not tested on Intel or on real hardware, and
kvm-unit-tests weren't run.

Guido Iaquinti (2):
  KVM: x86/mmu: Fault on reserved bits in nested NPT PAE PDPTEs
  KVM: x86/mmu: Reload PAE roots if a nested NPT PDPTE has changed

 arch/x86/kvm/mmu/mmu.c         | 11 ++++++++++-
 arch/x86/kvm/mmu/paging_tmpl.h | 24 ++++++++++++++++++++++++
 2 files changed, 34 insertions(+), 1 deletion(-)


base-commit: 692aec42b44998269c8c70b6160b127308bc9114
--
2.43.0
