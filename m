Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797232897;
	b=xEfHbVvwinogokT1pqallXCgYUJjR2crPJmlZHvNbqgCQWtMl2iQCb3rTjvljJOyHK4o
	 65ChvXUoPq5p6CAbHQkuUhhF/gbOlsoZD9UpnpRCfyJyDOSx/vIby9Vjz808R7bkuZSP9
	 Ffs0Q5bc3Ff0wus/gSPgSxL+atF99eZdOYilt6KhK5pNozGhhHuTWdkS3NDCyXsvWHzgm
	 ybzrzqIhX/3Xex7doGLzejk6FhLcsnW+zgU5ynzdcSSxd6e+wsWgvfy0hQKQOHI23Psvd
	 +51WHmDTNLXt/ZnZwHS5FoY2Xic+BnrK56zpsK1HHFQtbszgiYahbppqxpydzNXVeHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232897;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=qgoKVfdIK1TOtE8x9lHumffJny4Cy46OmyoeApSFbdg=;
	b=VUQwnu2fy4PHrL1fX53q07NI8awV2pem76TCnMWHBYhu6CNrjmnhiWCJqydfTtzoCod3
	 g3UEO9pgFLehCaumBZBRwiLl950+LkYFaDQYGoP3z4+/TFUpZUJmX63twqhmv/ZmmEbxp
	 rq1pQnUgZ4SeRNdzPdvb0MM2bda12RhzUNM6t9q0X8JfQI76F6it3PqHSPOULxHujeYxq
	 DU8t+TaXrD5aVRYXTx0SWi0GgZR1pBpMbi3U3yZBjpopYe/RirRBN1y1OetanCWBynPLt
	 Xq/de0OdMM42Tr83ffRb6i9cfJzPEaUhrFnSn33xdEh/nIu8ltzCu+b+chSNiJmSMXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A89E3606A31D;
	Mon, 14 Dec 2026 07:21:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A89E3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 0E0A768CFE; Mon, 14 Dec 2026 08:21:32 +0100 (CET)
Date: Mon, 14 Dec 2026 08:21:31 +0100
From: Christoph Hellwig <hch@lst.de>
To: David Matlack <dmatlack@google.com>
Cc: Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
	Alex Williamson <alex@shazbot.org>, Josh Hilke <jrhilke@google.com>,
	Keith Busch <kbusch@kernel.org>, Sagi Grimberg <sagi@grimberg.me>,
	linux-nvme@lists.infradead.org, kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] vfio: selftests: Add NVMe driver
Message-ID: <20261214072131.GA8257@lst.de>
References: <20261204015203.318020-1-jrhilke@google.com> <20261204082456.GA17602@lst.de> <20261204091115.6a24dd76@shazbot.org> <20261211161142.GA26447@lst.de> <DNI4AKYE1PJ0.31TGFTR8ZY1E0@google.com> <1d84211d-e593-4e2a-9c46-6241ae889c48@kernel.dk> <DNI4ZZ9P0FC7.1U8ED3BZ4FCMD@google.com>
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
In-Reply-To: <DNI4ZZ9P0FC7.1U8ED3BZ4FCMD@google.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Fri, Dec 11, 2026 at 11:06:17AM -0800, David Matlack wrote:
> NVMe is a standard PCIe device that is present on almost every modern
> server across Intel, AMD, and ARM64, and supports both DMA and MSI-X.
> Without it, most bare-metal machines, especially AMD and ARM64 hosts
> without Mellanox NICs or NV GPUs, simply can't run vfio_pci_driver_test
> or KVM's irq_test at all.

The kernel tree is still not the right place for this.

