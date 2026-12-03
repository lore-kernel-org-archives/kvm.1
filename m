Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307868;
	b=rTThGYnzNmF8C0G3cxl5qYqhtBvfvA+jAjsruUnr6Wh22FFrxYu4rM2lGICAUd02bWvQ
	 dXTXD0dCaybyDcAuPpWmK0Zd4gnDgEYiyx9Ra/y6DcEhiN3tsdjTuvUHhz9SzUdYpuzkL
	 iH0sk5qAvOzB/FyAAnw39pyPO/c4caMhBIyIrMNC9RxkZCtmK0/aDh6f7B9lkMxvitYm8
	 oxn/fS+UqDRDOFDVvesOqPMnDYH/nvKV0r+wB07A3q3MfjKXgzy4hibN7xoJEzyAz3PYV
	 WE2gnZma1cl7SevoFbukT/D5nykx0dFSZ5c/eE2aJjjLYNwtdN70BcKFB6noC+Q2RLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307868;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=+1ofS1ha4iTBMO/WeMngJQF0pe8temWq5TKx6wwFQow=;
	b=cDl6+vfsuv5CqNm31ZFW2xZoydxomMHFq80k0B/PtrZuDU/WKWf0TIx0L5TCy5QsUUny
	 U1sEH7ZuLx3UeHd+LTZi0FoBF9YDNg/ooY1QLrwEUOA3VMG73UQmPXVTgRj41477D60Bo
	 SkZnc0NOlt+9bzHALF98+B3ruPRK2t81kKjEKCzbbx261NKI4gpW79kFcN3lFGSGM6Q1l
	 f9lwYFTR+o19MxXaWzw2J6JplLyJELvpWIFu5E6TH7C3gwmXr2sqJVdSecr7xvx+CX+mF
	 gdaEFPVYWl0Hhf9PQNv+Woj8OGXAyZSbzOQEQOKdu4gUZgSgMQqgwT1hYruOSasdxzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jsMLngFf;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8A97606A322;
	Thu,  3 Dec 2026 14:24:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8A97606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jsMLngFf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796307867; x=1827843867;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=+1ofS1ha4iTBMO/WeMngJQF0pe8temWq5TKx6wwFQow=;
  b=jsMLngFf1SWwByClqBHROv1jTLbJb15Pob+7eIYQwxtctPJ3sdsiDsUg
   Nra35zkA8XFUxdBKHXdkarwlHZHqPaHsFUX1qw+8aKyoTNYZhug1yLSoF
   2eVUFZoryfGE0zE+rdK8cVFNLntyuuGtIWCH2n2/LO7XzAQSYoWzWegVp
   i/dZZedSuYUFL94ZB5h1XC84GNtgjnsC2uZduSQKYCw6tWyRPfkh7C8tf
   Usyvmr1ciGLrEtOqEQU633jMGxAU58bIIYfHUu+3fWRmtVyAerVWzTYNZ
   fstYezI/NeAsd7/Soi/1yW2vSKd6VssyOF6ifsXKOk31K/kqx53NeyGrI
   g==;
X-CSE-ConnectionGUID: PFLuHcVLReeixGHGt3BwSA==
X-CSE-MsgGUID: mTDW8inUSt6QoNBj1KD2hg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5264730"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5264730"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 06:24:27 -0800
X-CSE-ConnectionGUID: /lHAqfP2STSWE+xy6ZM0Vw==
X-CSE-MsgGUID: c4TjhBfMS6SVaEvfaaouvA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="15576527"
Received: from dliang1-mobl.ccr.corp.intel.com (HELO [10.124.240.160]) ([10.124.240.160])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 06:24:24 -0800
Message-ID: <531eab88-0071-4187-8c14-f225fb3a970f@linux.intel.com>
Date: Thu, 3 Dec 2026 22:24:20 +0800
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
Subject: Re: [PATCH v2 3/3] KVM: VMX: Dump the secondary VM-exit controls in
 dump_vmcs()
To: Sohil Mehta <sohil.mehta@intel.com>
Cc: kvm@vger.kernel.org, Paolo Bonzini <pbonzini@redhat.com>,
 Sean Christopherson <seanjc@google.com>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 Dave Hansen <dave.hansen@linux.intel.com>, "H . Peter Anvin"
 <hpa@zytor.com>, Xin Li <xin@zytor.com>,
 Shivansh Dhiman <shivansh.dhiman@amd.com>,
 David Woodhouse <dwmw@amazon.co.uk>, Chao Gao <chao.gao@intel.com>,
 "Chang S . Bae" <chang.seok.bae@intel.com>, Zhao Liu <zhao1.liu@intel.com>,
 x86@kernel.org, linux-kernel@vger.kernel.org
References: <20261203065149.2952509-1-sohil.mehta@intel.com>
 <20261203065149.2952509-4-sohil.mehta@intel.com>
Content-Language: en-US
From: Binbin Wu <binbin.wu@linux.intel.com>
In-Reply-To: <20261203065149.2952509-4-sohil.mehta@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/3/2026 2:51 PM, Sohil Mehta wrote:

> From: "Xin Li (Intel)" <xin@zytor.com>
>
> KVM now activates the secondary VM-exit controls whenever hardware
> supports them. Print them next to the primary VM-exit controls in the
> VMCS dump to help debug failed VM-entries.
>
> While at it, give the entry and exit controls the 0x prefix that the
> execution control fields already have.
>
> Signed-off-by: Xin Li (Intel) <xin@zytor.com>
> Signed-off-by: Sohil Mehta <sohil.mehta@intel.com>
> Reviewed-by: Chang S. Bae <chang.seok.bae@intel.com>

Reviewed-by: Binbin Wu <binbin.wu@linux.intel.com>

