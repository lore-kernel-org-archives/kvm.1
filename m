Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616584;
	b=st1j/+uVoRRS02UAKDSYgwXGGVuk8Ba96EJ3DkVf+FgaIAs4DvVbZkPfNRfHU99/H4Ed
	 tDmjCATSPYcnd3jad6EGciv0v/pxW/B5cjpP+a0vx92yEgPX1yAeYIomSMBz82KMnDzSj
	 FihDSV2ViuSWy4Xg4T0qXra5MK6u3lxH9Zpz0wDjIIguO36sKT4xwTWg94QmYLaZNkgy6
	 JyA93bj2NxZSzX5R/6fLuJwTaj117MFT/tZXwCSCVqM04eQLngSyWyixGCcQQJ4L2aYIz
	 cd3ClsEX+8Ce1qMLkIU+q7rMhURGBHo0XRx9DBR/uIYu3C7IfNhqWpf0x2RlJO9pcKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616584;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=gLydU4UdbpGctIAKxNsanRj3iSquqfPeHa1/lV5jI88=;
	b=AplWXvuzk1LWLmzMNPEAGd0Myry7b4gWIFAmm6AvQNnGPRCpujaSyC1uGfIBx0vVzTxX
	 zLcQI6/rn/t6P5hOanDI0CGHFydaoVDRyoJKr9tqETz3wuLuxLLg7Fzko4z2RPBEfN5WR
	 UzhFS/XjzSDvCveQupOw2YbSASe79CfDMcSUgDgCPj6IP9BBeLZisT8UvZ4sulS83wyoM
	 P0gU2kqYMemRkePSrnn8ry3hBPlueZg129LYXu+N3qj4hLW3zqQ7U2x4fhu36SURiuH7G
	 RKDG+5oDSBG4APHgm66q5Iq01r9bwNS7CVuP8a1MOXDflB0p+ZjXKviEdxlj8EyJGEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=af334h2e;
	arc=none smtp.remote-ip=209.85.215.197
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A69E3606A682
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 17:56:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A69E3606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=af334h2e
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce1abe80f8bso2059232a12.3
        for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 09:56:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797616583; x=1798221383; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gLydU4UdbpGctIAKxNsanRj3iSquqfPeHa1/lV5jI88=;
        b=af334h2elul9da9xWSfa8vcSZTrxcmJozR5odZfM6hY21Qk81n4lcIoYquN219rIBI
         JDqDfcsY3tSdojtS4GGne2C+VS/wwXeftnM46I2+FlVrmKaLPhkcEibQq1xRuOkLvIE8
         TiYe7kSRpPPM+sMxXm9Qk61Pw/WzXDA/kTt9Zt751HK0d9b5Ow55l+AEtUnzfpqwKaYc
         Ff+asAv9ZcjIX2Ivl+k8ZNsPXbmAPQIpkGKwHrNVw7lt7Y9xZ4b3gmdCFCBOTizjlUwZ
         kKFClJu4IaJ1Sw6CkLyJ+bHU9x4JjsiedNZlhl4YdtDLtZ0TKZ2AxgGfykYPCxIUpieY
         aewg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616583; x=1798221383;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gLydU4UdbpGctIAKxNsanRj3iSquqfPeHa1/lV5jI88=;
        b=DNV0mKZPA1XGPAa1uhryTP+i8HuHysEGGzEUmBGtkDN5mRr4pfzB5V3edydHJ+qQoL
         xtyC7ZueWOEygqapQydnPhV3PZ2JnXJg/OGInKm6KwbOV6EIjvnEiFa/F5WLh05kmgL3
         ZV9RFpOB9Xkx0NTpQMFwn+lXx6uAyps/bb+jJYytTI0daUrYAMcDoSELPenRqN3pbpdB
         cKR1g76PtJLFBgVw9VwhLfcjB3PVc1Rf2b8ZymefrzuXKBt0GIP023b/2mUd4De/FHm7
         NTbtWxedbNedqY8VWEkTxF1hRZaeD35RpAc+nICj4U6cif4mGZeufyns8xZbzfzGCMh3
         ckhA==
X-Forwarded-Encrypted: i=1; AL+hErHCP8gQfPN9KV7w4G3C8XdggGR1JsIEGdcEdXc4t4AE3PZiTT3lWAGePwtTeo0vo83mXdQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXDYfZWWtkWbFkuieHG5dkFaRWeB+O4BZS0LpD2PH0f8I1JWXJ
	qQe/KubY5W2x3IwPIH7Xk6At8UnWHHGmeUjVBhgG9Qbsx7tJx+Idd6bqBtkkKElLwY/S9L5oCdt
	0qMFYIcDphACN3wdShCSbQeHrVjtqAYKm+Q==
X-Received: from pgckw10-n1.prod.google.com ([2002:a05:6a02:8d0a:10b0:ce1:66cc:4350])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:7d9c:b0:3e2:b561:2b23 with SMTP id adf61e73a8af0-42b44ee3c9emr3348054637.18.1797616582883;
 Fri, 18 Dec 2026 09:56:22 -0800 (PST)
Date: Fri, 18 Dec 2026 17:56:22 +0000
In-Reply-To: <20261217-b4-pci-link-up-timeout-v2-1-4a120cfcc83f@amd.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217-b4-pci-link-up-timeout-v2-0-4a120cfcc83f@amd.com> <20261217-b4-pci-link-up-timeout-v2-1-4a120cfcc83f@amd.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218175622.1886383-1-rathodpriyank@google.com>
Subject: Re: [PATCH v2 1/3] PCI: Add PCI_VENDOR_ID_PENSANDO
From: Priyank Rathod <rathodpriyank@google.com>
To: Brett Creeley <brett.creeley@amd.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Yishai Hadas <yishaih@nvidia.com>, Shameer Kolothum <skolothumtho@nvidia.com>, 
	Kevin Tian <kevin.tian@intel.com>, Alex Williamson <alex@shazbot.org>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Lukas Wunner <lukas@wunner.de>, 
	"=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, Eric Joyner <eric.joyner@amd.com>, 
	"Nikhil P. Rao" <nikhil.rao@amd.com>, netdev@vger.kernel.org, kvm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hey Brett,

Patch 1/3 looks good to me =E2=80=94 PCI_VENDOR_ID_PENSANDO (0x1dd8) is in
numerical order and the existing pds users already include
<linux/pci.h>.

Reviewed-by: Priyank Rathod <rathodpriyank@google.com>

Thanks,
Priyank
