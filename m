Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236253;
	b=1vAgsfWOE3m8NmiQQb63A9yckSlSrYF9puVtjFtcTaRzkJefDy8XCtG9NR1X37kL3XIH
	 59zeoSB2eWpMAaGdjiVsh5uymRmOpuTWWxP55+T7MuqqgUCe4g3CfqQ93s5wGzWz7XBUN
	 8mivgwancWcDwl4prx1pOOCEFR3Wq7wtWm0iSwxoXa/LlRGdu/EjTxJrKP7DusXIVxdu1
	 pHda06I+i+d/ggSQtAhcmz+YG7JcIbQhtarNqp64whZW+8QMAT3hAkqRdp3t7Gf+dyW7V
	 D2EQ1p5eVH5EfP/XNd67zz92wTjvbl7TKF28CimJQzbdYaFuqEUl1+qDeA1ueo9w21Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236253;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=a6+cYr2ap0orOGapmYK7QGtKXB10ewgXIkKXkn1cZeE=;
	b=OohuZRoaFG9TGSmT09tVfJNoBy34L/iU+poQbOPdJ+ND8abp9PDExCz53YHzRdbQjpOw
	 IOB/EUhhgK1Z34oBbIoZvyPWIh60JUepVKDgSWn+7+iXj4y4iGGSG+2SFn76etS2hRiUG
	 rA9ICojUzHK632KDMVftKz+ynFWgbR8pql5N+R4KQ5wKJuBxIDvpjR6VDWsCUbkZSkfOP
	 VikG6PgAUrNlkyToH4xwFIAVfJB5DuOkgOXI8Mu+/fRqpNHHMhOjR3AB2mwb3Pcjn7bZe
	 N7P0DNwg1FFcTvjUPZunmXFv0t5gbJg4sdfF1m90BKUYCr8QgI/Uc/Y94yELoSOUb5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="VAiBvO/T";
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 268FC606A699;
	Mon, 14 Dec 2026 08:17:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 268FC606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VAiBvO/T
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797236254; x=1828772254;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=a6+cYr2ap0orOGapmYK7QGtKXB10ewgXIkKXkn1cZeE=;
  b=VAiBvO/TI1yylBYk7bOlrcpPiWbaBVH9P4q6aMlsRXYYFxzkap/z3ajP
   uvj2M8nO/11kt63inA49sQSM3maAB8MQwg6DEVlGJ0F36H6zo73n5OcYP
   SKoV0logk6u8laQtfuv9rQj0IFIwa2z9ZCEv+0DZVaGDayMn0T2JhpQu4
   iUfICTD+7D/Qgly8LJDMeuYItzfDMRf21RveXlS8Z6MKc4SrrxHm5+XhB
   AlMQxHDSjv8cUocvynnnyjnZ+GbMtlH4JFUcJmG8G4ukrAi7BdCvjHGnE
   xc9YAUzTCunAvUeQ5vAP07lhRKfL4PiAz7Cfowhy0FDEGj4OXGLKNkZnS
   w==;
X-CSE-ConnectionGUID: CP5vWuwdRTiuuPKt64KAwg==
X-CSE-MsgGUID: 0DSy0fzARHqF/TcnWWDlYA==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6249384"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6249384"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 00:17:33 -0800
X-CSE-ConnectionGUID: Q36dfT5KTmSQIoWPXefH4Q==
X-CSE-MsgGUID: x2Bkt4lgT2yRYjHqwg0McQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16585796"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO localhost) ([10.239.47.46])
  by orviesa002.jf.intel.com with ESMTP; 14 Dec 2026 00:17:28 -0800
Date: Mon, 14 Dec 2026 16:04:52 +0800
From: Xu Yilun <yilun.xu@linux.intel.com>
To: Peter Fang <peter.fang@intel.com>
Cc: Dave Hansen <dave.hansen@linux.intel.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>, linux-kernel@vger.kernel.org,
	linux-coco@lists.linux.dev, kvm@vger.kernel.org,
	Jason Gunthorpe <jgg@nvidia.com>,
	Tony Lindgren <tony.lindgren@linux.intel.com>,
	Chao Gao <chao.gao@intel.com>, Xiaoyao Li <xiaoyao.li@intel.com>,
	Binbin Wu <binbin.wu@linux.intel.com>,
	Sohil Mehta <sohil.mehta@intel.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Kishen Maloor <kishen.maloor@intel.com>,
	Nikolay Borisov <nik.borisov@suse.com>,
	Elena Reshetova <elena.reshetova@intel.com>
Subject: Re: [PATCH v3 4/8] KVM: TDX: Add KVM_TDX_GET_QUOTE sub-ioctl for
 quoting
Message-ID: <ax+jJAe6pQ5I8zpJ@yilunxu-OptiPlex-7050>
References: <20261204182022.324230-1-peter.fang@intel.com>
 <20261204182022.324230-5-peter.fang@intel.com>
 <axfDVTbGgIyrU4+x@yilunxu-OptiPlex-7050>
 <axiqY_n8T2XdsADs@intel.com>
 <axrSn1pj5mbjEy44@yilunxu-OptiPlex-7050>
 <axttgROKUMxHzECu@intel.com>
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
In-Reply-To: <axttgROKUMxHzECu@intel.com>

On Thu, Dec 10, 2026 at 07:26:57PM -0800, Peter Fang wrote:
> On Fri, Dec 11, 2026 at 12:26:07AM +0800, Xu Yilun wrote:
> > > > 
> > > > Why does the TDX module expect the host to provide the session_id, and
> > > > given that the host just picks an arbitrary value and frees it anyway,
> > > > what's the point of needing/choosing the argument?
> > > 
> > > My mental model is that sessions are a global resource in the TDX
> > > module, and the session ID points to a slot inside the module. We
> > > actually discussed having the module allocate states internally or
> > > having the guest provide state pages in the TDG thread [1]. But now we
> > > are returning to the host-based approach so the kernel does the session
> > > allocation. In theory you could have more than one session per TD but
> > > it's not a common case.
> > 
> > The changelog says the kernel only allow one Quote request per TD at a
> > time. So I'm wondering if we really need a dedicate ida to manage the
> > session_id. Why not leverage some existing TD identifier? kvm_tdx->hkid?
> 
> Hmm... That was an effort to protect the uABI so that a greedy TD
> wouldn't be able to make other TDs wait. For example a userspace VMM
> could in theory flood the kernel with quoting ioctls (even if there is
> no guest vCPU asking for a quote). So to me it feels more like an
> implementation choice. Using kvm_tdx->hkid (or any per-TD identifier) is
> an interesting idea. I think the tradeoff is that it puts a new
> restriction in the quoting architecture.

No, I'm not suggesting any TDX module change right now. I'm just asking
the possibility of removing the session_id IDA management to reduce LOC,
e.g.:

	/* Explain why use hkid for session_id arg, if feasible */
	ret = tdx_quote_generate(&kvm_tdx->td, kvm_tdx->hkid, virt_to_page(report),
				 gq.report_size, quote_pages, gq.quote_buf_size,
				 &quote_size, &cmd->hw_error);

> But there is no hard security
> requirement for a TD to only get one quote at a time (even though it's a
> common design choice).

The kernel doesn't have to retain the same flexibility as the module
provides. If per-TD quoting is what we want and the fw ABI doesn't stop
us from doing that , we can implement our code that way, is it?
