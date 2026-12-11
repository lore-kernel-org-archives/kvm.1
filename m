Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005509;
	b=3hAjTXTVoIPQDCEff6f+qPVt21+MgcF7L1ryDFiO2PgwtPIYi1A4EeHDfZHINiWasGhP
	 kZmokh0lGplxKxjjpyHTgCh1updK6JvUPIl6gpTvyWEw8KHA54ErfJ5plxF3LoXakgRQE
	 eTaFnxMFWi1EMgxv34JSJBtJyjKDjDxR+blxE512xDb3ZQvzKWJUO4ZXTMKqqMiGflADi
	 dlG0y3mjFaKe3AU5HaTrwPS3QkSGKuZYRVPsBExiOCM/Dz38c9t1+fQJDBLDXpX7rzkt8
	 7AzTTfrHPKNTa9NDqzAP1w12JOmCHvMu1JgHLaaeg3D8UuPaeCOtweRp7/vc2QnMr/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005509;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=upbPmT1LMxjPNnrM9qy/voBBoxaX0DURLN6xmYuJ9VE=;
	b=2h7y1HP2Km5u28BIvNIlGW6q3q56jaWPxFoaRS1wdjH7BQ0wJkZLPF29HvY+xlPl3VgG
	 aHDnM2Ui6L3dQ2p8aP5ykZOIpThKmsjI1cgn0ukezw7Yw/tkGOShXpWbMlXe3QDZM9D4Y
	 DtLQHFGiy0N8YB7NQLrDgH3tTqw8MYKwbJmNCDK63v8FN01HBBwkfM4HLSS1dSYsuny/8
	 tQcGUB1o78aTVKWeO3akNsbc9FM/DTQPtnAl6xJ/AyCH4JhLuWY+zhHWvO9F/WLsfz00p
	 SLkiFFvFEv7EIqbPfBaq6OuBkzyzgiQEAKicCMk5LAXYUlugJaoIYFnrghXYNdKAcPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E150D606A31A;
	Fri, 11 Dec 2026 16:11:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E150D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 48F8468D0E; Fri, 11 Dec 2026 17:11:43 +0100 (CET)
Date: Fri, 11 Dec 2026 17:11:42 +0100
From: Christoph Hellwig <hch@lst.de>
To: Alex Williamson <alex@shazbot.org>
Cc: Christoph Hellwig <hch@lst.de>, Josh Hilke <jrhilke@google.com>,
	David Matlack <dmatlack@google.com>,
	Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	Sagi Grimberg <sagi@grimberg.me>, linux-nvme@lists.infradead.org,
	kvm@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] vfio: selftests: Add NVMe driver
Message-ID: <20261211161142.GA26447@lst.de>
References: <20261204015203.318020-1-jrhilke@google.com> <20261204082456.GA17602@lst.de> <20261204091115.6a24dd76@shazbot.org>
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
In-Reply-To: <20261204091115.6a24dd76@shazbot.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Fri, Dec 04, 2026 at 09:11:15AM -0700, Alex Williamson wrote:
> > 
> > Err, what?  I really don't think the kernel tree is the place for
> > userland nvme drivers.  Use one of the existing well-tested ones like
> > SPDK to write your tests, please.
> 
> This is a device specific selftest driver, not a general purpose
> userspace NVMe driver.  We're implementing low-level tests around
> DMA memory copies and interrupt generation.  NVMe is an interesting
> device for this as it has the potential to support p2p DMA and
> migration.  It's also ubiquitous.

As have others using spdk.  I'm not going to force you to use
any particular infrastructure, but please do not add a user level
nvme driver to the kernel tree.

