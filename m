Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385823;
	b=rxT4li19bzbD7rk+LNVjLIPx8VQYcp4x0Ulw+Lz5TBGtz7qWfbzC9H/lSkz2mhUr1dtv
	 NaDPUv9XrHrU8K48xhe+pbN6epdnEroiWN3RXwfW66NP+plZE4aFFW3hEaKA0lfQMsg/t
	 xhcAFDvnpayKlqwcu08cxxJ2STSl3cY4STnMV9pfu8x9kO5ySnMO42ARsTgD4rvFWAjiu
	 0aGq0x1pDKFKLDRVl9QwlPQtlGotvLl9tWY07ctrmLX/BgjrBraBxQ94QCJG2c99qoRsu
	 p9wBo7xT23bDvzyqaGiG7C8VX8LCOlwVPGYUlfE0YCLHOsOn2jjoPgHd2ICirp8Zynw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385823;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gcW+qK4WI2MXS2qUT3riHhdTgfo7dadip+j4aK3Gb1E=;
	b=NAgA5dyMp+x92jXr08GD3YDCu1gQFH/WRFA3uNZPsvd7XYYEdoGts22KyMwGEekZ9TyL
	 WCWnEYs3/yZP6fKXGoK1onf3jPpDl3J2Xy0cmjSN+jN9DpVkHiyH7OEkI5E/T1eisWDLw
	 9f5mEBXiTc168bnrvTzI2d54/+1J1+KCUpmUt3MUjRY4Uy4Dlv9kaepcAXWX6CmMVLfg2
	 9x8FK3e7MPjvVbY9pmXdAlC2kAXlJadUVqLyrN4R8YtNqkri+9PKC9rgp7d5rVyrhrNUV
	 AZASmzzZP7ZCAagdypRQpEQQ/nHT3SUXAiiQErfwEpQg23W94UZW3kwAZPYA7NXe9Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 24277606A335;
	Fri,  4 Dec 2026 12:03:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24277606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p549216fa.dip0.t-ipconnect.de [84.146.22.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id A05BD245DF3;
	Fri,  4 Dec 2026 13:03:40 +0100 (CET)
Date: Fri, 4 Dec 2026 13:03:39 +0100
From: Joerg Roedel <joro@8bytes.org>
To: Melody Wang <huibo.wang@amd.com>
Cc: Sean Christopherson <seanjc@google.com>, 
	Paolo Bonzini <bonzini@redhat.com>, LKML <linux-kernel@vger.kernel.org>, kvm@vger.kernel.org, 
	x86@kernel.org
Subject: Re: [RFC PATCH v5 0/8] Add SEV-SNP restricted injection hypervisor
 support
Message-ID: <axKr4j3oXNnEpi4Y@8bytes.org>
References: <cover.1794171754.git.huibo.wang@amd.com>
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
In-Reply-To: <cover.1794171754.git.huibo.wang@amd.com>

Hi Melody,

On Mon, Nov 09, 2026 at 03:18:32AM +0000, Melody Wang wrote:
> Melody Wang (8):
>   x86/sev: Define the #HV doorbell page structure
>   KVM: SVM: Add support for the SEV-SNP #HV doorbell page NAE event
>   KVM: SVM: Inject #HV when Restricted Injection is active
>   KVM: SVM: Inject NMIs when Restricted Injection is active
>   KVM: SVM: Inject MCEs when Restricted Injection is active
>   KVM: SVM: Handle HLT intercept when Restricted Injection is enabled.
>   KVM: SVM: Add support for the SEV-SNP #HV IPI NAE event
>   KVM: SVM: Enable Restricted Injection for an SEV-SNP guest

For whatever reason patch 6/8 did not make it to my inbox or lore, can you
please check?

-Joerg
