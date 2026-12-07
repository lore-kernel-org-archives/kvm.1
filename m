Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628328;
	b=mXJMJiaWWcNCEAArRBILJVgfcqfAdui8jOoe2sZIFbm0yDGIG36dHULqMBD/yFKwPYQe
	 9cruIgXRSXEdOSXx2b5ZvoK+oALfxlPkYS54XiAxr7Wx5/2Dgl9o4XEQlG25hqX3qkloy
	 gEf2dLeKU0t1K2YSjImisjKYiy/UscUjX6eg+ynCz8RDTlOnI37oY6E0zM1GfBs8bIOfi
	 2ImZGu3S9u3Up1YKzxYd5wWlfPtl20o/wpILdQxfj8PdgDErf2c92ZIo8FiLgH5oOmr5A
	 CKMOkrGpq7yc4oIkDWpOBVTI2m2QDtVEdtE2S2U/jjR5BO/9X2wC9XDpKpvKC1fo55Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628328;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=h369sWz3Axvp6n2mnOzu2+bs8wY6VezPyzQRAf5dySg=;
	b=r0FXHUx0CHSh80W7ijh5Ak4bAC05XVGYwccnbjrplJAmJiqL3hi/xAhEc0Y4cRCB+Un9
	 MoR0795qQoTQaRivJDpck75lAFyUKUCGVJ5RMu4Uyl6+k94Q/i6LlNjXzdf8Jg5SjjJ6M
	 zS2N3VXY7luxMWd//CSNhx2Nv+xTOhh7+46Na6NP/JK6XfoAH7DaRvP6alR20l3hZSttW
	 Qt3xt902i7UTZyDcl/pkRiclK+vqwdjlD86D5pUsg5hVtj+wMPKw4mGcaw6BOVVj0NsW/
	 3ON4AI1dpZbQgOuNPQjZu+kfGL8o3yYqBO5D0prv8rkBloOIffOjUssAdeMP3h/rvnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 12DAF606A31D;
	Mon,  7 Dec 2026 07:25:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12DAF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p549216fa.dip0.t-ipconnect.de [84.146.22.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id 2B55B24602E;
	Mon,  7 Dec 2026 08:25:21 +0100 (CET)
Date: Mon, 7 Dec 2026 08:25:20 +0100
From: Joerg Roedel <joro@8bytes.org>
To: Melody Wang <huibo.wang@amd.com>
Cc: Sean Christopherson <seanjc@google.com>, 
	Paolo Bonzini <bonzini@redhat.com>, LKML <linux-kernel@vger.kernel.org>, kvm@vger.kernel.org, 
	x86@kernel.org
Subject: Re: [RFC PATCH v5 0/8] Add SEV-SNP restricted injection hypervisor
 support
Message-ID: <axZfF8l_J3vUqYgo@8bytes.org>
References: <cover.1794171754.git.huibo.wang@amd.com>
 <axKr4j3oXNnEpi4Y@8bytes.org>
 <c304b2e4-8024-4816-9342-72e6fa86445f@amd.com>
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
In-Reply-To: <c304b2e4-8024-4816-9342-72e6fa86445f@amd.com>

On Sun, Dec 06, 2026 at 09:04:30PM -0800, Melody Wang wrote:
> https://lore.kernel.org/all/20261207050113.623364-1-huibo.wang@amd.com/

Yeah, as I said, Patch 6 is not there. b4 also fails to download it and warns
about it.

-Joerg
