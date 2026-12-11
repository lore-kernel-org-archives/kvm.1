Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797021034;
	b=B9R+uBH8NNeWvrU8K+YzTReNUI1+WSYU1xB6y0kpazvZDLYDBpzydA3854OwDLbb3IRD
	 cBsN4fc6Rdwfajt4//LJiXl9GQaKMw1MkbH+D7pNI9LAYsHDpI7JJtiD8v0/uDX6fK007
	 uKYMeLkcBOJI8Nlv8RveCY58cdzeXFlce7pyDgp/nWfNCE5gvcdS6mn3Ibe6vimx5S6BS
	 zv1SS8VuTlIxWxUWv2Z7aTh1P6m3wLrVrJcVhsgCPEYKuX7mybLe7YwitRX/fI5kEqa5a
	 pikPEUngFnk9tp6YdSiK+aZCXhfnb4jH2MO88wmmSQyB7WtnD8q9TsJMclCpjcnS1dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=R1rlzwVH9upI1ef5TfvF2dGzITthRHNFHD8EXWclg1E=;
	b=ctpELBx783R+/X1Huunq7fpJsRsrhWOtlyoGzDSUso/WjrxfEleaDhMlS5VilUU+BkUn
	 WVxUHsUS47tDfTKGegDoK2fdYKaS9EzGWCEsa3bttpe4mUd6KPVd1RTyOHeH3H6FaH25v
	 djmOEdoUb9X4LcMfRcKIqSxU5S9V+t1O21V8oKkSZVYPdL28LzIg+uGIghaY184xycFnw
	 x9I76f8vCxBJTlSd/4RqWB7sCDgIjqpb5KAewP3jW1sl6HOtUjptLVZNDQLRlQEIWZfEM
	 Wcp+3qmIW6Ma9fwD04ibet5CMyea8Rtg3O9X/E7tMMZvG2aUxoyq1pEykPlP1eyDGjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=elmk0JKJ;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ADE7606A31D
	for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 20:30:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0ADE7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=elmk0JKJ
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-536c8f958d7so9137281cf.1
        for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 12:30:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1797021033; x=1797625833; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=R1rlzwVH9upI1ef5TfvF2dGzITthRHNFHD8EXWclg1E=;
        b=elmk0JKJgi5+UvgDnTrrNtc9BfQUq+aFkRgO157rE09wHA5hc1T2ECj/xQWlqePn2w
         SmyZ2HUDcG3yAC4eLageuAAEU3PEv6gwY2tYuVX0zX9st+qZMpPIzjmMyBQgMTPolswQ
         /E3KpMV7MTyd+zZjhVpmGkacHruoTK3qVBRY4WOT+a/HEeNi4jGiQss2Hizh9kP3F4mj
         hKWqi5h0iQXl1OBUNOQ4QW7it249VWO0SSo87/wDJ0+0Mugz0FqPVpsfTc91noCYWQef
         C6xVelzYpm6I7XIfOneBV7WzB5TyQEKJlWNrzsStPnxCG93zhbWWoN7/nLXBdXqYBefJ
         USxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797021033; x=1797625833;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R1rlzwVH9upI1ef5TfvF2dGzITthRHNFHD8EXWclg1E=;
        b=QtRRptLfYDdeyyQGdyrIDK9LbSsBfJwVuxeqOUWONFNZC1egmh0XW6wqBgCCniWcxx
         96tvzLJM5XLbZqPVSh20D23uXZ1FLjeOymcK3WOlxUuuubLaO2lgfTAlXaphVCSZ025l
         plVcTpE8qNh8bzA9A2CZDrCCfINpmHvIS3UkF362WclLwxWPQTxwURYtA9Bz4Wtn9Fyq
         2HBIrr7YZsfn//kvjpRMgXeq3JYbs5Hc7aSlpUNEiom0gkaEJQXBUZuD7Q7MKg9X1oPG
         LNT5Px1JpNRI65LEac3sEZeEQrN4toVLeG1E4f7DU9K9ezug7CQan7XN4qFUd1GdxgJ2
         OnnQ==
X-Forwarded-Encrypted: i=1; AL+hErG9xwlLQ5K/HAmAS8Qbpv0ah5YZ0LhWfpRCN0+RM6Z6o+tSUlleRJsM/f18jag/Z99cfGs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/QvAuAQKuZ/Q8xOnJf4605+/73AgdGBSnv9anoL3AYgvOLw6Vc
	jisB9byr48a71edZFweGyE3iNH3uazJo1QeU6sX3b+jfymnC9J5S7Fr/EH1Vy92xoHc=
X-Gm-Gg: AZFdTZdlTg+/GfKhN1Cmtv2xRDc8bQLBARwrEgDyeY2dzM0/0dixLqRP2i6hQv1AthZ
	JbDdXKeFTE2RQrI3Sy+NmlU0f/pQlcAJcLMW0PXe1nRZpy/tzf4sNvp1SCluZf9NslXpcltci7+
	XaHZTzxBpSHo/dfsH9AI1FuUj69o41uy9EphQBQYyuOUrjj1EGoeEKS2bAshE2HC9qPtxGbLauY
	YRYpulFsg4lamAVm9l00Q6VbOZb+u6ghloj1xAxXKSEbxuq27Lvtsv+qUOo4jTvzm93Hp5vwE6A
	8HpcHTt9HuhqkeO86I4EWfEcqq1b0fGOyoj6exWaj+AQvnudYLmdAznqNbmIiFG6GEqYi5Dcgv1
	VxJ/vySkc6YjpjiuWB2Cx/qBoym5xZoz2TadtkvU3yhsThGpVepNJ4gmrNR3ts4+Hg/9RgPkGZ8
	1cQTWXCtU/rz0yy4NKhcfyCG2zFJ2yKousl3MXo56xeD3mWtN0HzUQ4p4NO+e2c2se3sHg4m6GU
	trpRPR+mWRW/H5Aq/Xcw5dJYJ7tRrFBF+joqlvsCNb5mRfYDwgcfV91qcJ3Sgt7KgCyB56pTxtk
	JuMdHXgeCm6XiBwyTYyV8HWoruJDvffZPC5VPImHw53d4ttc0NZ47j/V1JBiFWQNyg3T58nTtej
	5ioZfFFGbo4uNHZAz6TChKe+tIMGE3vI=
X-Received: by 2002:ac8:5d01:0:b0:536:71ce:5d53 with SMTP id d75a77b69052e-55e990b415amr68258491cf.15.1797021032490;
        Fri, 11 Dec 2026 12:30:32 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3f1819dsm29376256d6.42.2026.12.11.12.30.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 12:30:31 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xc7GB-0000000DbLX-1ZNw;
	Fri, 11 Dec 2026 16:30:31 -0400
Date: Fri, 11 Dec 2026 16:30:31 -0400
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
Subject: Re: [PATCH kernel 4/4] crypto/ccp/tio: Move the SEV-TIO host TSM to
 drivers/attestation/amd/host as a module
Message-ID: <20261211203031.GJ2497031@ziepe.ca>
References: <20261211103813.3880585-1-aik@amd.com>
 <20261211103813.3880585-5-aik@amd.com>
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
In-Reply-To: <20261211103813.3880585-5-aik@amd.com>

On Fri, Dec 11, 2026 at 09:38:13PM +1100, Alexey Kardashevskiy wrote:
> Move the SEV-TIO host TSM sources (sev-dev-tio.c, sev-dev-tsm.c and their
> headers) out of crypto/ccp to drivers/attestation/amd/host/ and build them
> as a separate module, sev-tio-host, instead of linking the objects into
> ccp. ccp does not know about the TSM anymore.
> 
> The module calls what ccp exports: sev_do_cmd(), snp_alloc_firmware_page(),
> snp_free_firmware_page() and sev_get_device() which is exported now.
> SEV-TIO commands start with the length of the command buffer, ccp uses it
> so it does not have to know the structure of every command.
> 
> sev_tio_host_init() and sev_tio_host_uninit() are exported by the module,
> KVM calls them as before. The module also tries to create the TSM device
> when it is loaded, and destroys it when it is unloaded. The state of the
> host TSM is the driver data of the TSM device, the module finds it there,
> it does not keep it in a global.

The module init/exit functions seem really weird, can this exist
independently of KVM or not? If we have to wait for kvm then kvm
should be the only one to init. If we don't then kvm shouldn't be
involved..

I think this series is a decent step forward toward establishing some
modularity here.

Jason
