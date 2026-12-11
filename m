Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797020812;
	b=K3RjbboU48NvPGlKrabAR3GBFgECTmUvco4JNOSz8n4/l/6dPRalDaquQ2y/ZmBKVUs1
	 N9sPKXpDqAqs7EZYDgJdVvW2sUNab4ZFQqdk1PSJBQDENEWZuBVrh+rOQHL21TLCpzAn/
	 EThgHiFN9karrVyXG9MKgaePzzwPNbKCYo4UeL5KCim39CAV3Ap1LcvK6vlOf6EbbOCs6
	 D6xiCr8sPYMu/jf3Ytwp0aaYZvYU4ugBp0f2aa/SaP2ZQn0L5bAAoz/Q2rxLYLnMUBq/D
	 8BpGKBJjgmCoh1SZnY328RwS8yS0QGuVJfqnW2qSinAVqrHZ4qrAdXFxtPKi/LVBU1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797020812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=wbvgUxYqpvEKwB2lzAGpF+FtBRnJqraU3f6YICmGANg=;
	b=rcaJqeGUjIZaGp/eP5cdke6LilHIW6tzu/AP+1Es5oOMG0SszMqAnX4ZDRYHMMMhD4E5
	 f/vp4d1OmNfkLjA8KHwo7UyOj/wUqeZjeVUkhrSaeO+Ndns5sgwannskACjNpwCnkpF7T
	 53V/IZ/dxUkMnOWXaCfvW/j2WhaK3asvS5p4qAdNTn8Tzt/7gi7azKbVfiI51YJqjyKZk
	 ZHo74m6rXq8/iVLuJTCQwXOXkayUBrsLqOw4miXlJQueIK+K1zvqRUQd1gVdim6vbYx9g
	 Ucf7/VV6vT9FUnfZISvnng8xFlkQUQbq+Iz5qlY9dtkQHuyukG8WXxLeez8kFb91DLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=J4IrhxFV;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D9C6606A31A
	for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 20:26:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D9C6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=J4IrhxFV
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-93f22a8515eso112153785a.2
        for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 12:26:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1797020810; x=1797625610; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wbvgUxYqpvEKwB2lzAGpF+FtBRnJqraU3f6YICmGANg=;
        b=J4IrhxFVX3MAQYjDvngXvJZrvRp7ksfoigKmaB4j8RsCwqYiTkbMjb0SdMFoUrU2R0
         inPIEC1hP5F5uJO0tfzfC7HCl0iSMZnLOlKa+cAg60VM9VdnTG2ophY4Bq8wu6f9xncS
         OOPUQs4ZKFbWmCqEuQQ1nLWXGcGLWyfy9kbszuWppcQVyzyJYY9rIOCBqoO4PPagv5Ny
         hylGutp8vHqtcdIBeqvtslNM1DZir0s5RyPPFroacUK1upmThw8fcbjd2s9RKvjuOyms
         igULxWHb4uRaHTFo1ajtSmKv2+uWbgSm+OsBa48O8Y8z99QmFwwv5ENEv9hYBIMrHMW6
         tv5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797020810; x=1797625610;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wbvgUxYqpvEKwB2lzAGpF+FtBRnJqraU3f6YICmGANg=;
        b=IDcfUaj2ZbCFAtMo0WidS6RjHIh5LRu2hiIiE3V7p3fW8FiuPwprseSqZZuc5HUEnV
         ImzxB22JfydMFXX7CmbqqSwJKsVPaphVL3m50uys8E3kSEEo89CHj2m5iUE77qUTFdE9
         lPrt2/K5EAHRYZtPZVHUWjC7X8Dpg+LPEXlX6NUa1oNobqvJKOBC2xKZZ9A0s/nUqOJA
         WnH4qxtuxO6FhL/HBocJ+Rz4Ybo0krkx5BOmaWCa+cNIWw9WE8U/3CkJQyVLlVVP8pfV
         G/c0xNZFt9qFGwxH2lnF2CNMB2RW6yWJxim+FiLWQFSqGstL+ZV0eHXbI2Mtpo7+mn78
         M3pg==
X-Forwarded-Encrypted: i=1; AL+hErH6BCxC6LEFXNxjQFonhs4cf2iZmKglt5NZKO2FJMiXmxtGC0U8+gVy+Lb3+Vq7/MxH9Zk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ZQw62eB1PiL9l3+5roQq+4Ao/1jHC38JlXNWPlo75yD3k+ovg
	+91uGWl0wyhdTm8TQshCBQ7Ld82+X9EL96IaMUQ27hxoGpwGOORohz6ZIPP0TH69LHY=
X-Gm-Gg: AZFdTZcwd284W7XrGT79BQ4PmoYLDmlZ7WasuhkPs+bVRzu8xZdwppbDAEmNgTgf0Fx
	24LrlnM8DzY01OG0/f5/k7REmTsHxiC1KxM//Dv/Q1HRfXZ/EcK5VLhyAxcuhF9MSlkj7kKNUts
	/dAEIloAHVSn2kAnHTcNlCmccEMdMXML4dNq9qew/aBPSOg3TC11u6L4YHecf9JZXzIn5N7UA3p
	F29IPkymhh3o/B3wBmJNsJBYVNZmLtIT+DR5jxknFORulAIio4Y23k7JYwnqaEee+BNtFfnd7Jd
	AKO+CXwSbrasw6/c8Kk1SvWtcCx7yWaGlvBpRdPvJd0Fjt0zX60axo5acjhuJ9uvQNjMUPKJuvG
	DHzpOroDy4jFZ9AsPwp4gpeKl2z7Pt4U9L2Qx8+YaX6+znkTWfVuN4OWZYLntTPg57EeIqRv/WA
	xDusp+rxcj9Z9wCVo5valUQRUmhsberdT0eAo2eBdBPWU5WWUBL+ot0E8Ln8lCSZQSZfuc9FWsp
	zP97/C6K2H7OHLjCbRb12RyMi5mA65i+j1/3iraC9Wo1kbebpysNpWuXNxrOUaAJvpvZqAUE8CA
	DEHe7xQ7ToBf5sErTQK0XedtkfuhHtMMM6fIuIt3IKkPll5kxtTl/5QCb5bfh4xf8L3LAfvBlfU
	J1vO8Vd8g799LKbjhdOmwzKPdvJXwebc=
X-Received: by 2002:a05:620a:3728:b0:93f:3e45:a419 with SMTP id af79cd13be357-94ae6df8774mr581946085a.38.1797020810428;
        Fri, 11 Dec 2026 12:26:50 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4be0fa1sm312803185a.14.2026.12.11.12.26.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 12:26:49 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xc7Cb-0000000Dasc-0yk1;
	Fri, 11 Dec 2026 16:26:49 -0400
Date: Fri, 11 Dec 2026 16:26:49 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Alexey Kardashevskiy <aik@amd.com>
Cc: x86@kernel.org, linux-kernel@vger.kernel.org, kvm@vger.kernel.org,
	linux-security-module@vger.kernel.org, linux-crypto@vger.kernel.org,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Lukas Wunner <lukas@wunner.de>, Jiri Pirko <jiri@resnulli.us>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Ashish Kalra <ashish.kalra@amd.com>,
	"Steven Rostedt (VMware)" <rostedt@goodmis.org>,
	Jonathan Corbet <corbet@lwn.net>, Jakub Kicinski <kuba@kernel.org>,
	Vincent Donnefort <vdonnefort@google.com>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Tycho Andersen (AMD)" <tycho@kernel.org>,
	Ard Biesheuvel <ardb@kernel.org>,
	Eric Biggers <ebiggers@kernel.org>,
	Michael Roth <michael.roth@amd.com>,
	Liam Merwick <liam.merwick@oracle.com>,
	Pavan Kumar Paluri <papaluri@amd.com>,
	Joerg Roedel <jroedel@suse.de>,
	"Pratik R. Sampat" <prsampat@amd.com>, linux-coco@lists.linux.dev,
	Santosh Shukla <santosh.shukla@amd.com>,
	Scott Soule Cheloha <scott.cheloha@amd.com>,
	Ackerley Tng <ackerleytng@google.com>,
	Fuad Tabba <tabba@google.com>, Xu Yilun <yilun.xu@linux.intel.com>,
	aik@ozlabs.ru
Subject: Re: [PATCH kernel 3/4] crypto/ccp/tio: Let KVM create and destroy
 the SEV-TIO host TSM
Message-ID: <20261211202649.GI2497031@ziepe.ca>
References: <20261211103813.3880585-1-aik@amd.com>
 <20261211103813.3880585-4-aik@amd.com>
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
In-Reply-To: <20261211103813.3880585-4-aik@amd.com>

On Fri, Dec 11, 2026 at 09:38:12PM +1100, Alexey Kardashevskiy wrote:
> ccp creates the TSM device from __sev_snp_init_locked() with sev_cmd_mutex
> held, so the TIO commands have to use __sev_do_cmd_locked() and the status
> page has to be allocated by a special path to avoid a deadlock in
> snp_reclaim_pages(). The TSM is also destroyed from sev_firmware_shutdown().
> 
> Make the creation and destruction an interface of the TSM code instead:
> sev_tio_host_init() and sev_tio_host_uninit(), called by KVM from
> sev_hardware_setup() once SEV-SNP is initialized and from
> sev_hardware_unsetup() before the PSP is shut down. They are called without
> sev_cmd_mutex held so the TIO commands use sev_do_cmd() and the status page
> comes from snp_alloc_firmware_page(), and the init/uninit calls are removed
> from sev-dev.c. sev_tio_host_init() does nothing if the TSM device exists
> already, and sev_tio_init() does not fail if TIO_INIT has been done already
> (it survives kvm_amd reloads).

We really should not be directly linking drivers together like this
with direct function calls cutting across all kinds of subsystems. It
is especially strange that arch kvm code is direct calling into the
tsm driver.

If PSP is offering a multi-functional command interface then it needs
to instantiate devices for its subfunctions, not just cross link
everything together with direct calls.

With some AI help, if we start from the Secure Processor driver, it
looks like it gets split up into about 14 different subsystems. That
seems a bit extreme, I'm surprised this has not been brought up before??

So, can you think about in moving toward that direction? Look at what
ARM did in drivers/firmware/smccc/, that might inspire something?

This seems to be gently moving in that direction as we get a cleaner
compartmentalization at least, so OK for now?

Jason
