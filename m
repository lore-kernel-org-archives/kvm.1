Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796348748;
	b=X9ODVk8Myn5foFgZvygmVj0JkIz2IwaZMn8OMoP+kFN1qLtKCEdt8CH3j+Lis3sbiijZ
	 lJJCbRjowSpF6yW7ycpP/KgvIiicdHztswcQq8P1kRR+zMeqIpeOzWtLyficOxBRy4BVd
	 InyfHwyzhaOnmG68NDfdav3eUoXo8rRASeee58A41jE+BtY1Kxz0jWinMsuCSIySbDssC
	 TxO3zavc78l9gUdwbYgcb7P/+59G0FLrDpxaDlF94lORaIaoJ8YGexKopQNz0nAittO5M
	 vDD86pMb8Hrssmme2FPG/vUnmxmCVokzuhfRaJH6QS4PjjR11tekmhlPChnG13HL/Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796348748;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Cc:Subject:To:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=udIOw0IQFiTk2tK2pLWczT2A69xCdNusIwV9zqLS5qg=;
	b=RTvsLBjzy2LvYY68oWyUPRfzv5yQl/Rs+XiUOFVtUXkmIwHkEWguxRercufDvDNgSTcv
	 k/NHt/wXvI/K9eAlF8svsd+c4sL8lZTJ9HnoZiDbQz5CbYMSFa47B9xu/xKJJVsfh0TeI
	 3vlihjlDcPMOWpUDz9cCy9xLdtWkMsRGRMuCFgM5s0QTHmxZGzrc5HTvmVqQAFr2nzfqj
	 LpX6BPbnFb1DrNzuIH57hOAaht4L2laftVRLR7UEF34dQVGzpjyUcLpfiQi5vDySVdSzo
	 4rkcjncZyMLviOXr3kKOhH/iY2fA6HEO457d2WQQe6am0D8a9zWP25iV61+vD4I9nQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iJaJ6Rw4;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6936E606A32C;
	Fri,  4 Dec 2026 01:45:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6936E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iJaJ6Rw4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796348748; x=1827884748;
  h=message-id:date:mime-version:cc:subject:to:references:
   from:in-reply-to:content-transfer-encoding;
  bh=udIOw0IQFiTk2tK2pLWczT2A69xCdNusIwV9zqLS5qg=;
  b=iJaJ6Rw4q+BSeEP9XLiE3/TVdR5Vm/Bn/ebqSsRyXR8gqHrK5cAPwKaC
   +iSnjzCJqD7fZtNZRxGQ+nbW9nEq/9dwr9tj1HlRlDHzShi8DdDvf/4uP
   5sEel2zI8mZGy3RqEvSaEHtMI31Vd7YmavR3/xwck6cIlm6/2VwbeX/vB
   SvPESHuPIzkkP3TqGXoYABG7egHBJHrCIBuuf0jGpeYCfDKZ05KBJ9jkU
   6odbqVMo9MWODqjFrHMBUqT0s7sZg7q3nQLcRtCK3sngreOqyJBNqhYnE
   CGO2UN0XRNW1yiO/jMIDNKi8bdip8tCv6JEen0e8IjMh2AO0rA1E5uuwH
   A==;
X-CSE-ConnectionGUID: 7PrV2JhnTdm2JskxrS+ZQA==
X-CSE-MsgGUID: 9E/69987TTezy8g/D9Z+Ng==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5224283"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5224283"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 17:45:47 -0800
X-CSE-ConnectionGUID: 1jfHwSsjQKaFeYR9LDMp/g==
X-CSE-MsgGUID: riT73p1CQZaaxb+o0K5DNQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14238445"
Received: from unknown (HELO [10.238.1.144]) ([10.238.1.144])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 17:45:42 -0800
Message-ID: <12413e8c-5c07-45c7-a0bc-70a6c99b2370@linux.intel.com>
Date: Fri, 4 Dec 2026 09:45:39 +0800
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: baolu.lu@linux.intel.com, Vipin Sharma <vipinsh@google.com>,
 Pranjal Shrivastava <praan@google.com>, David Matlack <dmatlack@google.com>,
 Robin Murphy <robin.murphy@arm.com>, Kevin Tian <kevin.tian@intel.com>,
 Alex Williamson <alex@shazbot.org>, Shuah Khan <shuah@kernel.org>,
 iommu@lists.linux.dev, linux-kernel@vger.kernel.org, kvm@vger.kernel.org,
 Pratyush Yadav <pratyush@kernel.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>,
 Andrew Morton <akpm@linux-foundation.org>, Ankit Soni <Ankit.Soni@amd.com>,
 Nicolin Chen <nicolinc@nvidia.com>, John Starks <dev@jstarks.net>
Subject: Re: [PATCH v8 01/18] liveupdate: Export symbols needed by modules
To: Samiullah Khawaja <skhawaja@google.com>, Joerg Roedel <joro@8bytes.org>,
 Will Deacon <will@kernel.org>, Jason Gunthorpe <jgg@ziepe.ca>,
 David Woodhouse <dwmw2@infradead.org>
References: <20261123044949.3610702-1-skhawaja@google.com>
 <20261123044949.3610702-2-skhawaja@google.com>
Content-Language: en-US
From: Baolu Lu <baolu.lu@linux.intel.com>
In-Reply-To: <20261123044949.3610702-2-skhawaja@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/23/2026 12:49 PM, Samiullah Khawaja wrote:
> From: Vipin Sharma<vipinsh@google.com>
> 
> Export liveupdate_register_file_handler() and
> liveupdate_unregister_file_handler() so live update file handlers can
> be registered from modules. iommufd uses them in a subsequent commit,
> and it can be built as a module.
> 
> Reviewed-by: Samiullah Khawaja<skhawaja@google.com>
> Reviewed-by: Pranjal Shrivastava<praan@google.com>
> Signed-off-by: David Matlack<dmatlack@google.com>
> Signed-off-by: Vipin Sharma<vipinsh@google.com>
> [skhawaja: reworded the commit message for iommufd]
> Signed-off-by: Samiullah Khawaja<skhawaja@google.com>
> ---
>   kernel/liveupdate/luo_file.c | 2 ++
>   1 file changed, 2 insertions(+)

Reviewed-by: Lu Baolu <baolu.lu@linux.intel.com>
