Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.13.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797074812;
	b=qRNScJufNQKeJQRMim7piGirBHpGq6vAWE15cmcBmU/skLXC+SnwaWCiU9Yic2IbPz/7
	 bQRjno/1KQBQPbtnbkScajKq5YRwskcWmaWqtG3ePjI8PlQ9PzmgJFeWPJrpVhf0V3yWp
	 vqkkC6nMVTTZpknR8IEQKyPXAS2xLYXis8BXwQeKq/ANpsaEwFYlcHO40HtnO7f0Pr7ow
	 r86sQPNQT7GqOAkBg4njhTGLiySLAsRbMQYNB9X06DHkRfa97FVzssx0NM/xqIKykQ/nT
	 2nCdtWcPhBWvuwugBZpKQbKkXyBC5sFNB09Lmr0D5QIhujA6dtusekzlh4GMOdQhl9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797074812;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=xsdnqdpL+QFONkiOgpNn5t9v8LRuzMXsseSYojEalmg=;
	b=tNa19+cpsWZssh5uH2k4qvmuWVKA++Ega1jiOvI/b30dn0fLWoZVivY1TM4cRb4ewdzL
	 HrHaM//C/h7vQ2hUs4lKkS3R+FlbaYWtcRlNRyJVjPrEoXAA0A9EeQQ3HuxfN9mV6lSC/
	 H6m5O5W8Oa7FQL55GZkbHCDZJIPmwZXggJ61X0yMayGhM4jZyvcazXToMSk/noGg7iotM
	 0Yx7p7s5pTxvNKUT2gb4fqHnSH5EQhhIen8NWJfltz+uhlqRAJv0wjP3S6DnwdGTpAL9g
	 feKnCMgfwzqHr1E5PdlqQ79DRuJYJFVEpMNQGEc8/8WQu/WzVvrRDQTfKn9awG5dQLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=VzecvjJ0;
	arc=none smtp.remote-ip=52.13.214.179
Received: from pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.13.214.179])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCA02606A325;
	Sat, 12 Dec 2026 11:26:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCA02606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=VzecvjJ0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797074811; x=1828610811;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=xsdnqdpL+QFONkiOgpNn5t9v8LRuzMXsseSYojEalmg=;
  b=VzecvjJ0/LxeS+Ze0OraChT9rliy6SRHPB9qvUqR8kfCldEZBQvgmsOg
   06KdwtEQ9PvscTS0rd6znGiPJ4bQx/Mu2LHYLQl+VHG22ZGKXYcC7Eqkc
   m5lvtkN8JWCDXcS9U1gar7FH4PgMZIdwhd4TZpg4jyHtSFPxSyelVwRCY
   QfHGqO87XUFCTdopBD2ddDjX0jJzKs4JXE04fY5l2NXqNtBJ80djFWy7N
   8ep6slhWWIhjugT/Xvuk0tLhQrAXaZpmiFQOpljMUy+OaWeNcCw8aywWh
   lWxAsudF8jqVcHJblvPgAsJq2aiOMfbfGDFAnELKh6nLIosYB3pCKQAtt
   g==;
X-CSE-ConnectionGUID: wGEsL63pSn6TyTJnljyFBQ==
X-CSE-MsgGUID: WavQRRRuRXOKP9jASAwepg==
X-IronPort-AV: E=Sophos;i="6.29,96,1794873600"; 
   d="scan'208";a="36707011"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 11:26:51 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.105:26638]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.8.157:2525] with esmtp (Farcaster)
 id 15318712-e2ac-4129-a880-1b81741530db; Sat, 12 Dec 2026 11:26:51 +0000 (UTC)
X-Farcaster-Flow-ID: 15318712-e2ac-4129-a880-1b81741530db
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:26:50 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:26:47 +0000
From: Alexander Graf <graf@amazon.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Arnd Bergmann
	<arnd@arndb.de>
CC: The AWS Nitro Enclaves Team <aws-nitro-enclaves-devel@amazon.com>,
	<linux-kernel@vger.kernel.org>, Paolo Bonzini <pbonzini@redhat.com>, "Stefano
 Garzarella" <sgarzare@redhat.com>, Stefan Hajnoczi <stefanha@redhat.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>, Robin Murphy
	<robin.murphy@arm.com>, Andrew Morton <akpm@linux-foundation.org>, "David
 Hildenbrand" <david@kernel.org>, Mike Rapoport <rppt@kernel.org>, "Jonathan
 Corbet" <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, <diapop@amazon.com>, <mancio@amazon.com>,
	<mknaust@amazon.com>, <nh-open-source@amazon.com>, <kvm@vger.kernel.org>,
	<virtualization@lists.linux.dev>, <iommu@lists.linux.dev>,
	<linux-mm@kvack.org>, <linux-doc@vger.kernel.org>
Subject: [PATCH v3 21/23] nitro_enclaves: Let 32-bit processes use the ioctl interface
Date: Sat, 12 Dec 2026 11:14:11 +0000
Message-ID: <d20a8e3acce47c1b42067ef3ae0d755a386803bc.1797067714.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1797062400.git.graf@amazon.com>
References: <cover.1797062400.git.graf@amazon.com>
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
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA002.ant.amazon.com (10.13.139.96) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

A 32-bit process on a 64-bit kernel gets -ENOTTY for every NE ioctl,
because neither the misc device nor an enclave fd sets .compat_ioctl.
The ioctl arguments don't require translation, so just add the default
compat_ioctl pointer to them and hence enable 32bit user space to drive
the device as well.

Fixes: 38907e124088 ("nitro_enclaves: Add logic for creating an enclave VM")
Signed-off-by: Alexander Graf <graf@amazon.com>
---
 drivers/virt/nitro_enclaves/ne_misc_dev.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nitro_enclaves/ne_misc_dev.c
index cce72df61955c..36c3c2390bd51 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
@@ -68,6 +68,7 @@ static const struct file_operations ne_fops = {
 	.owner		= THIS_MODULE,
 	.llseek		= noop_llseek,
 	.unlocked_ioctl	= ne_ioctl,
+	.compat_ioctl	= compat_ptr_ioctl,
 };
 
 static struct miscdevice ne_misc_dev = {
@@ -1870,6 +1871,7 @@ static const struct file_operations ne_enclave_fops = {
 	.llseek		= noop_llseek,
 	.poll		= ne_enclave_poll,
 	.unlocked_ioctl	= ne_enclave_ioctl,
+	.compat_ioctl	= compat_ptr_ioctl,
 	.release	= ne_enclave_release,
 };
 
-- 
2.47.1

