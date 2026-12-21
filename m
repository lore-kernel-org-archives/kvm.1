Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797822503;
	b=ut0Z8uCtOlHC/mOrtEhm+kNb+ovZioWU4+0JuSuj2zikEkTewZWLHIylI7LDfZXxh2r2
	 RoQ70+eE1nFvFiUGcTd6yqq170PeNZ7tqDJJHvh1Ey4MzoJRkcu7tSPfib38a2AFbXFup
	 PeF5bvEdhD1Dftv0FAoLXkg8cWI0zBZmVmEVfiXLNWkM1w6SoNbbPtnNkpsM8PKi7cRlg
	 JuZMw0b39tgZeawjvWnpaGwtT9AfN5ZAzNhpUz5pQ2eiE8RkOii8XejM6clIOdqEkvbbM
	 HIHhnWBu8alYzj8SI3guH9A5QbsWUSfllyocVCaFvVLl9+8syHcnvQJzehLY2NBKvGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797822503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vFz67jvGhJLMh49BC1tIWU/dO0WbOpDqjnugsbKK8mE=;
	b=hLYfayNKlgIORmzAWSt5bj9GSKWWSyaX2QN0at9tEX/197zg7zhR27olq4BNZDZkMkaL
	 R1/IdNvRlpEh/rzbdmdSh9xhsaC60vWPDTEkzc29uMMFvBAdqtRQyU9ck0jwIqrNH+WJ8
	 lOJavhtuWqLtTvGaKTfyfC51sXTsrfyRmAdhkaXL1VeKbVqQwqnkrrdJTIXWHqy6DD3Gc
	 furSK97gG8ptPD5objvn6IACL2U/kb3qt7fCT3R4UgLJy43P8PqOGJfGbfGbmSDnbvccG
	 BIcB5TSNz5UM7WRGcYrlA8fXEn3l6CNEcXwGBk9QjDAEeH/vV99HkUsDOUjcG4KKSIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s++uiGhR;
	arc=none smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC9D5606A6A7
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 03:08:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC9D5606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s++uiGhR
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b7d6fd7eb6so34875177b3.0
        for <kvm@vger.kernel.org>; Sun, 20 Dec 2026 19:08:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797822502; x=1798427302; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vFz67jvGhJLMh49BC1tIWU/dO0WbOpDqjnugsbKK8mE=;
        b=s++uiGhRhUHOXVY/+IffNA6N9DMj83ywpO0n4x/AEIdtYpKgDEdi9G13Ifzlq0nzVk
         SRkQNEd3S4QojdV9uzgBjyJBl75tYrwJGPnWy+tBfKFaQM83s8U3e9dt9Eju1wg0PInP
         za4eApTcBTa1Xtq47F+F+9ftSc5EXMhQj3Am93P4vQnUhSpsCj9Fe/BFx70QCCTWxoLr
         gcYaXKxtRVuo2QxTzubdGPDyMnGsr62Rzkn8XrtWDZR091LHtVlS/m900nHXBQ7SKMhY
         0BaZSjB+aKCw+whkMLcDUVd3YKnmL3BlzL7KFgsmMieq8b7ArwQ1Am4WTM9f7UHeZItr
         K3KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797822502; x=1798427302;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vFz67jvGhJLMh49BC1tIWU/dO0WbOpDqjnugsbKK8mE=;
        b=rqrXbPQdU05YeRKG4pxXiV/I+jOowSaZXM/1vLlwmAGW1ybdgtyOzqni7zs9PrL0W2
         RASe7kWO5iYpfReKMjCtoBoztCgNnQYahV3E6Ce5vG92BzoQ4BIYCf3xOyNDlMk4qL+E
         bi1KSSCqfQ1pjfwKtdEwZa5iuIVeNx9WE46ZJr67BYkaCjTNzCFCfCHvIuuqpVLckiMk
         uA80rDZQcs5qfRo1dmVSv4qBdYY9wu/IJSCCJMojiV6HJalEi8vJPv6Yam7oNoyX7Uco
         9JCQE1OnLCXx8ZUGUgWtK2xLmwIai6HA3/mPTgd33IF1J9FOWMLWv5/bGSiua0osskoi
         VlXA==
X-Forwarded-Encrypted: i=1; AL+hErHEKs2CbZgC+UDLif7imV/IipsPwbb/RSOG+576w0W5+iJk56kPHIl/O8JKp3OUn1tllY4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRVCHZtBuPRIG+FANCPYJHJJPK57Cv8SauL/ilX0c/Ylk3O7rK
	Z7aLNAZAArnLeu4s2b5eCl+GQDOGEvgPg9aj5v94PjkpcW++MRqaEe+wnDmWdJlR
X-Gm-Gg: AZFdTZc1yJxggUxeny06kOgXX1uz8DnV5z69GkmK5Ul/epLTsxNcso6Or6sMeNHCUqe
	UngZ9OwN74OO2BbTc9RJypoQXk78QdCIynQVC3NOa71Iz+RcCsLwx885PLvRX+UZOC1kg9Jn0Q6
	5KGNWW1bJkmAFfIiGDQNs6qEIsF4Rr35CMxwc2IOy5jcahCKoJHNZrpIzS8mTWqqecuOmp4jTQn
	fPXIfUhR3MBZ5X7Po8JVSRHMWg8IseHqG99RykMQHs0qaSMvAWKaB7QEPoLy31hPUQHQH0IHkX3
	+g9Hf3TLFBOmPSpQ6K5zlvSsm877NbWI+83K7v9QFRYzNkA4k6kdVw64ajxd7kmaaERFubWuWgH
	MwnG6QjAA0c+qsgHye34Dyl/ZRhRRnbwZ6fDHLeIh6d1DrbImYLe8m2hGZSZWeYQaoMXTPOW59u
	TdSLUecsqpcTnxd+dzKSsSSizlYe76pVhKJdeYba6qVYO+puy4VJ0uTx7cTfyXd6CapKE7ELOGz
	8X562IPm8cUsfD6w2K/liM/4SjEpvPJnXHJHQNfgAQYmuzMufaoUJNVk0XeNLKBEXKybbDWEt4p
	BWm4qIWGhHL1VuTFKivRKGjiZfCoz8Ylq2xqdA3X5wqu25NQLTltCwK60behrkk9OM8PdJHi0Dc
	H/wR9FAgTV/wIvFi1W5C587t3Rzg=
X-Received: by 2002:a05:690c:398:b0:8b9:4ad:6359 with SMTP id 00721157ae682-8b904ad6bcfmr2219557b3.63.1797822501729;
        Sun, 20 Dec 2026 19:08:21 -0800 (PST)
Received: from mm-saas.. ([162.142.111.32])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2e86f19sm28530817b3.19.2026.12.20.19.08.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 19:08:21 -0800 (PST)
From: James Widner <jameswidner2@gmail.com>
To: Longfang Liu <liulongfang@huawei.com>,
	Alex Williamson <alex@shazbot.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>,
	Yishai Hadas <yishaih@nvidia.com>,
	Shameer Kolothum <skolothumtho@nvidia.com>,
	Kevin Tian <kevin.tian@intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Giovanni Cabiddu <giovanni.cabiddu@intel.com>
Subject: [PATCH 0/2] hisi_acc_vfio_pci: Two fixes in the resume write path
Date: Mon, 21 Dec 2026 03:08:18 +0000
Message-ID: <20261221030820.2624632-1-jameswidner2@gmail.com>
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

hisi_acc_vf_resume_write() in the HiSilicon accelerator VFIO driver has
two separate problems.

Patch 1 makes the compatibility check gate the restore. Today a rejected
write stays in the stream and is loaded when the device leaves RESUMING,
and after one successful check every later resuming session of the same
open device skips the check.

Patch 2 takes migf->lock before the write position is checked, as was
done for the QAT driver. Today two writes to the same migration file at
the same time can both pass the bounds check, and the second then
writes past the end of vf_data. samples/vfio-mdev/mtty.c has the same
order of check and lock and is not changed here.

The two patches do not depend on each other and apply in either order.
Both are based on vfio next f920bde87fe6.

Testing performed:

  - kernels built from vfio next without the series, with patch 1 and
    with both, in x86_64 QEMU/KVM guests with KASAN and lockdep;
  - the driver file of each tree in a test module with a mock VF;
  - patch 1: a rejected stream is loaded without it, -EINVAL with it;
  - patch 2: two writers forced to overlap; a KASAN out-of-bounds write
    without it, -ENOMEM for the second write with it;
  - x86_64 and arm64 W=1 builds, strict checkpatch.

Not run on HiSilicon hardware, a real VF or arm64. The test code and
the logs are available on request.

These findings were researched and validated with substantial
assistance from LLM-based tools, including Codex Daybreak, DeepSeek 4.1
Heretic, Claude Mythos 5.2 and Claude Opus 5.5. I have reviewed the
series and take responsibility for it.

James Widner (2):
  hisi_acc_vfio_pci: Only restore migration data that passed the match
    check
  hisi_acc_vfio_pci: Fix f_pos race in hisi_acc_vf_resume_write()

 .../vfio/pci/hisilicon/hisi_acc_vfio_pci.c    | 53 ++++++++++++-------
 .../vfio/pci/hisilicon/hisi_acc_vfio_pci.h    |  3 +-
 2 files changed, 37 insertions(+), 19 deletions(-)


base-commit: f920bde87fe6c62b993e72e9a1eeb4cff7cf4268
-- 
2.43.0

