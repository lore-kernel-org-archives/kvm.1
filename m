Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796030779;
	b=VZ/VgDfJ/Hlh8EwKMnu6/RFuoMWi3mmh9oAQYGfyzkehAVW0+KLyrN68TjqknSO10BqF
	 cY/P7Kr9tY1mv6ymClVxPqtrd+ey+eQc5R5IVnR/8JCUCGHhqlgWKOB8Y1Sr//lFe7gB2
	 w4esjhXEdnmBPezjciKZqCAD2LDyJabiXiJe8Qq12rBYMg91+mU2J7whux0+evcvSN7nm
	 +ANzStk4mX2ZMOJM9wxhdr0BGaX95GioBcFG8NiegEkM7PzdffWWMigCQma7TgZn+Kj8r
	 imBYuMcSEv16FNnKOTTfNNnl/7IQL5eP4VUlFx4BZRj1oMwg/iKdV4gnr5TSHRAJMWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796030779;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=srSHfeUkix5ksjk36iP0sHFBg51wV9DcYAwT4YlHiZs=;
	b=hQ5DLh1WerHfsUgFs6hkiquJTCyIVTECYAM6weoI1C9WOK7Bej0E77DaJUq6iZouOOUU
	 gtO3aKJVXmSCsbn+eIio2Or31vZz0wxbWWj0454nnr/a9a585VKjxe+mqQpWRpoBERy7L
	 +9SQKfGKm6KA5sf7k1Wh+an/z1MKEA/GmdhVMxCai2JNQyyaX4M/FF842sVJ1r79vbPxA
	 8Kj9e+Axm6s36XXRTY/9wjmWF+fkd3YVVSUffJXfWZrcLvWt/ytIaZ1cwRS2BitTcOCIw
	 Dyrq7zLbitD0msn4hMjMa2B+M1ywoECOqcnd59rAalAjzRdX1Rf3aUEgdWEuav8x/dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 71AE0606A31C;
	Mon, 30 Nov 2026 09:26:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71AE0606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p549216fa.dip0.t-ipconnect.de [84.146.22.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id EC81B24567E;
	Mon, 30 Nov 2026 10:26:16 +0100 (CET)
Date: Mon, 30 Nov 2026 10:26:15 +0100
From: "Joerg Roedel (AMD)" <joro@8bytes.org>
To: Bryan O'Donoghue <bod@kernel.org>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
	Vasant Hegde <vasant.hegde@amd.com>, Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>, 
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
	David Woodhouse <dwmw2@infradead.org>, Lu Baolu <baolu.lu@linux.intel.com>, 
	Jean-Philippe Brucker <jpb@kernel.org>, Rob Herring <robh@kernel.org>, 
	Saravana Kannan <saravanak@kernel.org>, Tomasz Nowicki <tomasz.nowicki@caviumnetworks.com>, 
	Eric Auger <eric.auger@redhat.com>, Joerg Roedel <jroedel@suse.de>, 
	Srinath Mannam <srinath.mannam@broadcom.com>, Oza Pawandeep <quic_poza@quicinc.com>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	Alex Williamson <alex@shazbot.org>, iommu@lists.linux.dev, linux-kernel@vger.kernel.org, 
	virtualization@lists.linux.dev, devicetree@vger.kernel.org, kvm@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-media@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
	stable@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>, 
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Subject: Re: [PATCH v8 0/4] of_iommu: add support for "iommu-ranges"
Message-ID: <aw1BCgwz4xF4rMaJ@8bytes.org>
References: <20261120-add_iommu_ranges-v8-0-d90486973b73@oss.qualcomm.com>
 <d0e76f09-a360-4c1d-bfab-c5658f2a69e0@kernel.org>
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
In-Reply-To: <d0e76f09-a360-4c1d-bfab-c5658f2a69e0@kernel.org>

On Fri, Nov 27, 2026 at 03:39:12PM +0000, Bryan O'Donoghue wrote:
> What's up this series. A number of other series are predicated on it and
> therefore are stuck.

Needs reviews and/or acks from either Will or Robin.

-Joerg
