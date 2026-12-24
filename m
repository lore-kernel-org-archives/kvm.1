Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798076460;
	b=rrmnD4Ia0RMIeEVJm+1qs4NnDjFSqAFYhwATKFnNUYPV7l0EnAv8509p4vedCCpmQYFP
	 NmHH4L6OPma25JGi4XSavM03WzXTD7VqtLtGn6jgmux/rd7vv5zWki5mb3ak7e4rJU2Pd
	 qCMde4UFcTWRDp2aCTBgsHHtk0hG+Xj3sh96WNwhVZdm1MVyXl5zn38GeSSCQyi85mXlB
	 j75nFI3BTG7mQhV+8hJ5QH8R9u6va0izyit/NtYono2CuBmUwiejIxuNsEcqZ4b3b6WN7
	 GignEFQHlLZ1UJH7jb1jbqUnLWNZ+SLf9K227VIHmQxUzhMj3Sh+5tbaaPjH/C7ku9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798076460;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Xbl5Z7lFthFjCliFnp15DWNpF+qCD4f3DmXVTlyAfyU=;
	b=qwhTUVJcHy01ueGFqUiMEdMDqhLkwXSPghh0HOT/crS+p2+U5RtAWjMOAX5tdPs5ZIR/
	 e7tT49DPedm5SgdFsVRCp5k/6tMpsVa0N1T+ZQgR4zKYl6lkmOaLaF3rEnNsvlKfCr91Z
	 czlOqw9Knkrc9O7OVQjOXnzP9iLNnMyVZzvSPwvalsxwf7HMQmrptIup0ao2fB3wzuW1Y
	 DIeJcYXIOmumOfE9cVvpRmu36pVzIjArcVMih3tlf5kiQ3M4netFpkP8VEGEnwduqU8h1
	 jJnhw19NrAycoh0uben8ZcepWiGonIgs3buH36ngcfH/2RUcTqHv5P1kA1eZ93IwLWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06AAE606A31A;
	Thu, 24 Dec 2026 01:40:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06AAE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 0dc11caaff3b11f19a56ed5b684f684d-20261224
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:570ccfe6-42f7-4f1a-b60b-8aa92967bfd4,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:20d00519bdae26c25f2ff00006af7e8e,BulkI
	D:nil,BulkQuantity:0,SF:102|123|865|898,TC:nil,Content:0|15|50|99,EDM:-3,I
	P:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0
	,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 0dc11caaff3b11f19a56ed5b684f684d-20261224
X-User: zhaoguohan@kylinos.cn
Received: from ubuntu.. [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <zhaoguohan@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1057668957; Thu, 24 Dec 2026 09:40:52 +0800
From: zhaoguohan@kylinos.cn
To: Alex Williamson <alex@shazbot.org>,
	David Matlack <dmatlack@google.com>
Cc: Shuah Khan <shuah@kernel.org>,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Khan Zhao <zhaoguohan@kylinos.cn>
Subject: [PATCH 0/2] vfio: selftests: Add cdev second-bind and PT replacement tests
Date: Thu, 24 Dec 2026 09:40:45 +0800
Message-ID: <20261224014047.29315-1-zhaoguohan@kylinos.cn>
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

From: Khan Zhao <zhaoguohan@kylinos.cn>

Add two test cases to vfio_iommufd_setup_test covering second-fd bind
(-EBUSY and re-bind after close) and IOAS replacement via
VFIO_DEVICE_ATTACH_IOMMUFD_PT.

Khan Zhao (2):
  vfio: selftests: Test binding a second cdev fd
  vfio: selftests: Test IOMMUFD page table replacement on cdev

 .../selftests/vfio/vfio_iommufd_setup_test.c  | 55 +++++++++++++++++++
 1 file changed, 55 insertions(+)


base-commit: f920bde87fe6c62b993e72e9a1eeb4cff7cf4268
-- 
2.43.0

