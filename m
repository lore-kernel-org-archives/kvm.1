Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628637;
	b=10EbszC8qrhecL9IGXrh9cuaOT3V14pKFsqHCzLmGwnx4jt0fEo5R2gW0BwsOjzr1Szu
	 oXj6YM6me8Ddvk7sc30ANuUlFDGSG9Ky/YqFrE42zrJ4XzT+Lh16OZiIbmdyS1bBU6mYR
	 plTlrVy344nYiKkDWtN+2YkjoxsOM3S3+t+LOgKRHpFK7DwN8PnG7AGY5ryHdCO0m6SkS
	 x7MUisUHwDb1xa03CMMJKddUjtd2hDxostri2NzQlucsyGgsJGIEZtQUFXZNtDqmkobUE
	 NxW8suIVxi/PcdodCcVveXrkzLejbvxB6fC2rEfPaLDh8//oVqxt8z/1IXc2A9c1lNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628637;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=VXzDf1MC16usBU0Ch69nPeTQK7vw4jJT3MYg8j/CClw=;
	b=2zB15c73Gr3tCcdtbqtfIOb8gTkTUVDOi7Izf9eMKVwaon7lixK3I8qizikPsR/uS/gB
	 KXCegPe4vFjtkjIY59d/s4bnNM/axyeUffkCe5iIMINoa/7XEWvJWnDQfLsuPhDSuwqVh
	 4KaLvSsY0lksHSK6JPPYsKKmZWvOw5JH46lcsHbe2ONbkhDtDCEiLX6a21ipOxFH4wlkz
	 rgGuTgQHEIaLPV7DmQmGSwJEuhoFuyxjiwcBREExfU34mwkzpnOoy/ciVsO2mtoR91rny
	 8qjK+Ii/M8XfA0E57PlgAr1upbJkN4HynUDkEh0SuJNopVR8k3XH8q7AX3cVn4k3yIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D30C3606A31D;
	Mon,  7 Dec 2026 07:30:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D30C3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p549216fa.dip0.t-ipconnect.de [84.146.22.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id 782372460AC;
	Mon,  7 Dec 2026 08:30:35 +0100 (CET)
Date: Mon, 7 Dec 2026 08:30:34 +0100
From: Joerg Roedel <joro@8bytes.org>
To: Melody Wang <huibo.wang@amd.com>
Cc: Sean Christopherson <seanjc@google.com>, 
	Paolo Bonzini <bonzini@redhat.com>, LKML <linux-kernel@vger.kernel.org>, kvm@vger.kernel.org, 
	x86@kernel.org
Subject: Re: [RFC PATCH v5 0/8] Add SEV-SNP restricted injection hypervisor
 support
Message-ID: <axZgc5BFup0osN53@8bytes.org>
References: <cover.1794171754.git.huibo.wang@amd.com>
 <axKr4j3oXNnEpi4Y@8bytes.org>
 <c304b2e4-8024-4816-9342-72e6fa86445f@amd.com>
 <axZfF8l_J3vUqYgo@8bytes.org>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axZfF8l_J3vUqYgo@8bytes.org>

On Mon, Dec 07, 2026 at 08:25:21AM +0100, Joerg Roedel wrote:
> Yeah, as I said, Patch 6 is not there. b4 also fails to download it and warns
> about it.

Nevermind, seen it now after my coffee kicked in.
