Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381284;
	b=VVy8alVPFrou50c1oIrVD5de+Udbwa6JVEqprjtr4t6zQoEjmhiPsXQvAHaPvc01FF5o
	 vD26yjiQyxT1g7ntzwNSfBB3isv2m7yGLuR8FTQ3D8CjyhJnbYJaN2ba0SibuqlyaUdMz
	 uuBcw4kwlKHR47xyk+K/OwaYzRKq2QvCa3+RvXopTUgDdBVVWjrdFj1OmXn6PSTLW2UDU
	 EPt5e5kn3KKjRwjIjYFCmFAUPstS/2wWsR2wbsqOr91/PctADpdc1s81h2rtPEfV2uZI9
	 iVmnzodiLMsJE/+4O1PcKSbkNvJS05JaxlWVQdC4yQ4fPbkd1bsvcZ8AxOQjLsdpWkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381284;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=LwFK84EA3h1Vf+c9YGMDPPBKdNVaSF0qYfOf/sofYs8=;
	b=utuq33uNM5cPAMFB4m56n8q7e6TknIE0NeJsQTtQmxSce25SnodnGjHyUNWhwkN3JoOX
	 rO1FvicAXi3+6wKCKyTvy8SBEKFaryAtxeK0lJHTuILZKfsZjkD0GJN4oxm/Ah2vH+4lz
	 j456nJHM04dzp0cvwxt65ibrCI/XlTGjD0uCkmFMW4siltPSsHnXzMNbx2eHBGJAsQ59D
	 E8Vh3SjdHJ4A0txak+V5YfOky6755wr3+Kt9Ugvt7a76vcQAF3XFBr/q7FklVXcFILi3R
	 eDbVLZuvhO20HDFoOyakcFdC77O3H+cfN6iYjF3tsjIS05Kj0x781xUhO4dZJjlTI5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=W5pwKhmJ;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24C79606A69A
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 10:48:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24C79606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=W5pwKhmJ
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso8625335e9.1
        for <kvm@vger.kernel.org>; Fri, 04 Dec 2026 02:48:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796381282; x=1796986082; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LwFK84EA3h1Vf+c9YGMDPPBKdNVaSF0qYfOf/sofYs8=;
        b=W5pwKhmJYNgt/j5pB4QNU8Fvj6oFblwS9tw+8usLquYekvvq7h5RYF3H0WOZi5TKHd
         uzLdmp2NGF/dfGuMdi4KNhKYgYnUggQjpZXTrot0T7S+xY71s76Yy4rOugIDmcdw92cl
         m5C9xmXn4A3GKZZrnArVQK7n655U/0nqgnPQGEmcrwZqhA27C9BhlBe5eIucczZH8rYI
         epdyxRtCYuk9WiDjfZmXvJqNyJLHzH4ZK3OStofCRvw3UsTroxN2ipZmDBqZMPfB/LJ2
         76+tTKc/H3JpvvgmooLe7PMtXgPOqVP8wGzQqaYIo+eXDarZXet7lCSZbGQZXGu0LOVE
         wT6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381282; x=1796986082;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LwFK84EA3h1Vf+c9YGMDPPBKdNVaSF0qYfOf/sofYs8=;
        b=0iItMOHLs3LiFIMBmYc+mWc3e3e/bqUYj8U0cnWZB3i8eSdCNdJqr748sp+7rh1upJ
         b37N/8F3fj7e3Ee55mgo3zSHZhXYeVPABfzX+RpZcn7VgQqr/H/aWdZAOaqcs5F8vSfo
         97apigkriLRIRn1OltE+7FIOxj1rjAwdPCNlkL/JkNFytOv+J9NPhgfEnfJ/F3WGaSnS
         vD+NZiAa6cK7LKPcqaT1kktJYfzM9ad8ZVbt0aKCyNOBYCutHhBB/ZLEYifnygpuC3G7
         3GZfUtym2+yELcSqdQGA1IQlRhG48dknJ5ikyJeujQbvB+pnVqWiB6oq1FDCm0Z301U0
         ThfQ==
X-Forwarded-Encrypted: i=1; AL+hErEZOp6iTS66ovfvl41gC7g27TrqolDV1BIhtRT4Wwi5PvnQ/3XE6gMys/E8P1DViPPr13Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z+yB/411NBf2AQnGiXRbcr7gMCjoMPQji/0LJfZniPFgLAwwGjF
	4imoxMZNl6xtmFqGqKeNzpEqxCLoXwzSITJAycY+BUDDg5KWpOPz2e7705JpvA571Zc=
X-Gm-Gg: AZFdTZcZCaitXX6XrmFnWx3N/QwfJJ6xd8pO+bJ1Rfjlsb+dU2Dfzz4ZV+yf7bJkAmM
	T466WvX7LDeeICW5al3MxSiDeoHu16Nb9rkddxSvK3tMBgC6B7KYKkP61MY6n79pbYKwX/5K7a/
	19oLeq9OEqM5RhHMMRcG2mcyt7/itJw72rPPCk9CZw0aFqN4P3HKvAMYdNR9tOylD1pvxLI5kCW
	sQ+GnoQSdmGxOK3aCjOMVi3Kb5mqjp9WYwqV/gKtYdIQWaHaKvRUvN7q/o8TsVrnqEH9bKOJiQ9
	1k5VpBEmnPFA690CvcQYWbeg8Sc+oNN0bklflf7RD2eaXgj8dnNjGR8zVM6vaXg491WL0Z76P6N
	EBNGo37ud6foJahmh36TJWBWKT9Qaf+wZ+Vs1Bzgio1dVALwoSrADZBzTDtaALIgtmLZQQ19UOc
	PMIC9loCxwueS0h9ZRfjUCwIAMWqT5JCbaAh1qhIN8tmHtlt/sgRY2hgm7J8gvhkuqZLoaGfFXi
	kCpJRMcUPmCdKi+JTGEI1BIC0jwGS0DWi1D0cSbVQYOAP+gKLgm678leB4+MlLRkZQLN2QSjBfr
	iFcLXRQMR0edb+oJu9dq7dl+1APmivW1yd14tPalvVu339JgC8hXUf8dkDLaubtSEEne8h1Ch3p
	WVnorquFBfYg9bkec
X-Received: by 2002:a05:600c:c16a:b0:4b1:4017:c4f4 with SMTP id 5b1f17b1804b1-4bbeb89cc31mr23504535e9.20.1796381281689;
        Fri, 04 Dec 2026 02:48:01 -0800 (PST)
Received: from localhost (p200300f65f125a08416a865ccfdfa883.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:416a:865c:cfdf:a883])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bbea0a642asm27243645e9.0.2026.12.04.02.48.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:48:01 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Danilo Krummrich <dakr@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Michael Kelley <mhklinux@outlook.com>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	linux-kernel@vger.kernel.org,
	linux-hyperv@vger.kernel.org,
	kvm@vger.kernel.org
Subject: [PATCH v3 08/11] uio: Allow untainted use of driver_override
Date: Fri,  4 Dec 2026 11:47:26 +0100
Message-ID:  <173102d4dbf394d75c2d8683a439d5d674b47987.1796376468.git.u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796376468.git.u.kleine-koenig@baylibre.com>
References: <cover.1796376468.git.u.kleine-koenig@baylibre.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Developer-Signature: v=1; a=openpgp-sha256; l=2269; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=fmoK+AJJa2DFCn/SxTKYDXgza5Pj7Snknue1h0C3bFg=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrEppJ1CFkEmMJR/90hoqtbx/Lg9iKeIk0sICRV 0T0oJZTemqJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCaxKaSQAKCRCPgPtYfRL+ ThFyCACrSEkmpq6Q1oGSUc1V2fjrz1Q6r42evp4RXQriSj5Kx3sEGkTxr04h7PnZjoAKUpWtzhz oHwr7CJ2ZoRVaigut5BtYKprwvcWLKb/kSCZc7CBUQiiTREPoBr3JLxjTLXvP89dQAoKLINSxyL D98ghJtpJY2yaGtZxabZsYyBDHtewl7sciVTnoPODCjJTfYiJqCaGhss06UtzCoZBEBO1N0Tr8x orVnc8HDbWI1sNkk+z5TBIV+RRIfx+bqUJ8xpTQ/7EUvPQfieASPCv4VaoIUgTOzFtCI7Sbf3xU 95ncAM5WWjRmCh9+K9MsqKUxn5FEIe3NgvUPv89H+1iO8c+a
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

uio drivers support being matched to devices using the driver_override
mechanism. Add .support_driver_override = true to continue having
this mechanism work for them without tainting the kernel.

Reviewed-by: Michael Kelley <mhklinux@outlook.com>
Tested-by: Michael Kelley <mhklinux@outlook.com>   # uio_hv_generic.c change only
Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/uio/uio_dmem_genirq.c | 1 +
 drivers/uio/uio_hv_generic.c  | 1 +
 drivers/uio/uio_pci_generic.c | 1 +
 drivers/uio/uio_pdrv_genirq.c | 1 +
 4 files changed, 4 insertions(+)

diff --git a/drivers/uio/uio_dmem_genirq.c b/drivers/uio/uio_dmem_genirq.c
index 263c1ebc2d57..71992431770e 100644
--- a/drivers/uio/uio_dmem_genirq.c
+++ b/drivers/uio/uio_dmem_genirq.c
@@ -309,6 +309,7 @@ static struct platform_driver uio_dmem_genirq = {
 	.driver = {
 		.name = DRIVER_NAME,
 		.of_match_table = of_match_ptr(uio_of_genirq_match),
+		.support_driver_override = true,
 	},
 };
 
diff --git a/drivers/uio/uio_hv_generic.c b/drivers/uio/uio_hv_generic.c
index dff92dcbb10d..255c2b5730f6 100644
--- a/drivers/uio/uio_hv_generic.c
+++ b/drivers/uio/uio_hv_generic.c
@@ -407,6 +407,7 @@ static struct hv_driver hv_uio_drv = {
 	.id_table = hv_uio_id_table,
 	.probe = hv_uio_probe,
 	.remove = hv_uio_remove,
+	.driver.support_driver_override = true,
 };
 
 static int __init
diff --git a/drivers/uio/uio_pci_generic.c b/drivers/uio/uio_pci_generic.c
index c0cab3adb7b0..9785df9fc5de 100644
--- a/drivers/uio/uio_pci_generic.c
+++ b/drivers/uio/uio_pci_generic.c
@@ -140,6 +140,7 @@ static struct pci_driver uio_pci_driver = {
 	.name = "uio_pci_generic",
 	.id_table = NULL, /* only dynamic id's */
 	.probe = probe,
+	.driver.support_driver_override = true,
 };
 
 module_pci_driver(uio_pci_driver);
diff --git a/drivers/uio/uio_pdrv_genirq.c b/drivers/uio/uio_pdrv_genirq.c
index 87e43821ab0c..022178248962 100644
--- a/drivers/uio/uio_pdrv_genirq.c
+++ b/drivers/uio/uio_pdrv_genirq.c
@@ -261,6 +261,7 @@ static struct platform_driver uio_pdrv_genirq = {
 	.driver = {
 		.name = DRIVER_NAME,
 		.of_match_table = of_match_ptr(uio_of_genirq_match),
+		.support_driver_override = true,
 	},
 };
 
-- 
2.47.3

