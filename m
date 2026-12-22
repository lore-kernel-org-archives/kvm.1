Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797907658;
	b=5UW86QWxh7gjXcktUUsC8lq1VnmK6bEgUrxPAaxTY7uiTSVfTin5SeqbeYw5nqVWVj0k
	 lZsFdX3xgJfS3VYPGDbdFQaYE+sEc4U+AYUcQNVuxIT9ooEC7NDioCf2kccYLZvl3QqM0
	 pbIGJhgnWCMlIXHXY8+63DA0EtUMX0s/UJMq1pCdLh8WauLQ8Np/h4RGMQ1nYLScNQULa
	 lALrXfpsI9Pt832iuc/MTFRT/mSrsc7/cUA5MM2HPYSqdnhuso3+ugSFbRMztvKLg7xae
	 Usxm4Y7tTi8c63MMXwujxcpwOUptfiJhFhoTn5WbsqUnabo5cLUm+zLtysztPPA4A8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907658;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=DlrpO4MXkG2QsUkUROMa4Pf/2Vzv0jdwo9fYfocLiWY=;
	b=Y9fSzXVwdm+7iG4cUYxtjzFa36z2o5ljXzmnLIuLkBJIIltYmsw6NRRCNLNfYXxgTxnz
	 RfI+e14YngdKX45+XNx9xOVh+AM/1BlMzDeNU6r0uJBmAM32ac7Q+zvDrc/rR8glIpTZJ
	 /qhAtxllERm36Q0lWyS1Tdtt4rV61cNZvlmheeO62IyqJ63ZjHj8SkHut0ix2mJ3KAgJS
	 06bWNapqzNuza+yAk70Ktdccn1rDxxjED7coIuZb5yOMNq86vELuae4O8r0qoP9ko9O+T
	 gV+IQYu1zmVbCf8rrfsrRnDg7QUhRzyG63qs1Jbk+Q2P8oHZRugrw+KIxB3Tty52QVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DR3FJ+Pm;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6845C606A333;
	Tue, 22 Dec 2026 02:47:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6845C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DR3FJ+Pm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797907658; x=1829443658;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=DlrpO4MXkG2QsUkUROMa4Pf/2Vzv0jdwo9fYfocLiWY=;
  b=DR3FJ+Pm+c3mfGbtKy5GPOMlh+3BMJ2ogKIuKTdFWWlLgeWEx4XL3rbJ
   2ff9Z5sHoc04O8Fk8t2/VZwhKAQLfycbc+/ixAjzs/WleMjNOydHbsjxv
   mW8zPZvI0N87ymOLYtzodg68O5hx9Bve132hTeAz2J0cTR6Bdn6yjkTgN
   C+T+Y0h8XdSmpoxhbdatZc0m1EnHnjBfQqPFr6Xe0hpZyQZTRJEonF8te
   +9rjdWNGPY8nD/jsgo4PwbDaRycJStj0fyPvUAWEboicFhUwDjKZJHYof
   1RKi5lThyOV0mSKf82vmJppdqQ4HSGYMoVmnCaRu0ysTOHl+gfJY8w3ql
   Q==;
X-CSE-ConnectionGUID: qJ8+2hmHT+Gl4f4pAbUYQQ==
X-CSE-MsgGUID: rLH8dNVcRaWADIt0sdrVrw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7016199"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="7016199"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 18:47:37 -0800
X-CSE-ConnectionGUID: WQ9wHPJnSPS/wupu4IDceQ==
X-CSE-MsgGUID: IQZmcu2cRPK3WzxM5dWIeg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="19088331"
Received: from soc-5cg2134p5m.clients.intel.com (HELO [10.238.3.131]) ([10.238.3.131])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 18:47:33 -0800
Message-ID: <54a8b693-60fe-4901-a397-a395cbb06f51@linux.intel.com>
Date: Tue, 22 Dec 2026 10:47:30 +0800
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
Subject: Re: [PATCH v7 2/7] x86/virt/tdx: Configure add-on features on TDX
 module init
To: Xu Yilun <yilun.xu@linux.intel.com>
Cc: x86@kernel.org, linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org,
 Kiryl Shutsemau <kas@kernel.org>, Rick Edgecombe
 <rick.p.edgecombe@intel.com>, Dave Hansen <dave.hansen@linux.intel.com>,
 dave.hansen@intel.com, kvm@vger.kernel.org, yilun.xu@intel.com,
 xiaoyao.li@intel.com, sohil.mehta@intel.com, adrian.hunter@intel.com,
 kishen.maloor@intel.com, tony.lindgren@linux.intel.com,
 peter.fang@intel.com, baolu.lu@linux.intel.com, zhenzhong.duan@intel.com,
 chao.gao@intel.com, artem.bityutskiy@linux.intel.com, nik.borisov@suse.com
References: <20261222-tdx-module-ext-v7-0-712075981c3c@linux.intel.com>
 <20261222-tdx-module-ext-v7-2-712075981c3c@linux.intel.com>
Content-Language: en-US
From: Binbin Wu <binbin.wu@linux.intel.com>
In-Reply-To: <20261222-tdx-module-ext-v7-2-712075981c3c@linux.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/22/2026 12:26 AM, Xu Yilun wrote:
> The TDX architecture identifies some features that are off by default.
> They are classified as add-on features because enabling them affects
> existing TDX systems: they may change existing feature behavior, or
> reserve more memory.
> 
> The TDX module extends TDH.SYS.CONFIG with a new register argument to
> specify which add-on features to enable. This new argument is a bitmap
> that uses the same feature bits as TDX_FEATURES0.
> 
> Although add-on features can introduce overhead to TDX runtime, the
> impact of the first features will be low enough to pursue a simple
> approach - just enable them when kernel support lands. Pass the bitmap
> of features that are supported by both kernel & TDX module to
> TDH.SYS.CONFIG. Initially, the bitmap is 0; it will be updated to
> contain specific feature bits as subsequent kernel changes support them.
> If a feature with high overhead appears in the future, this can be
> revisited.
> 
> The TDX module requires leaf version 1 for TDH.SYS.CONFIG when passing
> the new bitmap argument. Set the version field to 1 if the argument is
> used to enable any add-on feature, otherwise keep the version as 0. This
> retains backward compatibility with older modules that don't recognize
> version 1.
> 
> Signed-off-by: Xu Yilun <yilun.xu@linux.intel.com>
> Reviewed-by: Tony Lindgren <tony.lindgren@linux.intel.com>
> Reviewed-by: Nikolay Borisov <nik.borisov@suse.com>
> Reviewed-by: Rick Edgecombe <rick.p.edgecombe@intel.com>
> Reviewed-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
> Reviewed-by: Xiaoyao Li <xiaoyao.li@intel.com>

Reviewed-by: Binbin Wu <binbin.wu@linux.intel.com>

