Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796849994;
	b=a6211v1jTvVSk4o3XiEX1CbAUtxmh+jiBcZtZ8yL7sr5qsWkm6AGkX4dyi7aWpXAQ7KL
	 FnDmLLUgc7TOJOImQTj/Py9gdx5qOF3bKNBQcgGvaEmLQzoJdPQ0eAZijIzi8cDbVqEok
	 pmf5n2EJId5XmIu7mgkMJMVvCrMDcJNHJggAn+9tgiQNLFU9NnN/YIN+NvutX0w/cne3p
	 5qZWm9n00WG4gQ/5UbZmsWn5LufyAH/SmLMWe33ZeMxNlSC0bGQUiRPJv9quv0K99fUEU
	 961XIJnfhH3k1jRWXvhsjKw2Od57pK0QtqaxcZSZm8aU+7f2ka/XcHhE/ASggxYg9wA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849994;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=3n0Lcyc1E6U5kOSp/cuZEnd+vpAUK1VTP4jgZYMTyBw=;
	b=MDr2AKZXlyS/P5kjycsaIrMr6T7zGYe1NnaH7V6qDhNxq5b/k7AIlItfDweNv6Tk9GBf
	 d0k0HnOxZwMN9XKdIFf01LzKAhN1FDO1CPrEhAG52rGrOeys0BLtVTcPWaqGAV98X+16H
	 V56t4DrwlO8NcP5gtbiejjlfwbe1tx2nRM7WefwRvDh2EHaqFsMNzStgzELQwDUk0+fud
	 f0G7hg7PJN8a17wwI6Cp061aDs41zagWAzFn5UtbLR7yluHX6TvvalLX+TZytiqr0cO7A
	 GMGp5r3DdRJQI4Twto/hbMJ011xu8nuewl4kabqvQRrpmqBwEB87eBHLs1pvZbmhUJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QvpT95jS;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=qk6mDRM0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB1BF606A31D
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 20:59:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB1BF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QvpT95jS;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=qk6mDRM0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796849992;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3n0Lcyc1E6U5kOSp/cuZEnd+vpAUK1VTP4jgZYMTyBw=;
	b=QvpT95jSU9q0lq8vT8PtZfZyu7C7FG63xuw4m9KbYtOaQFYAoHqKqu6620FLFHaPhuUZkY
	4A+HWZRcEbMErUvD9m02bT/67N0Vrf3g7GMkO0m9uOsMhUXjXAIKU+BYjuCLLMwbG45UQa
	lYc9Etd/3qEiqFWTQcYL8teZ1U16z1o=
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com
 [209.85.210.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-266-u10SyhuNP729M85p82jmTw-1; Wed, 9 Dec 2026 20:59:50 +0000
X-MC-Unique: u10SyhuNP729M85p82jmTw-1
X-Mimecast-MFC-AGG-ID: u10SyhuNP729M85p82jmTw_1796849990
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8df43ca2a45so1199795b3a.1
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 12:59:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796849990; cv=none;
        d=google.com; s=arc-20260327;
        b=XJQegvuh+Ax5x1+Z6/47MzzG4Ph1edXRAoundiJwnOVrbkumui5h/cCk5XAbLsR70D
         rUObCwoOIyN9DjB/x8E90rj+SUmkY/2eImPbAWP4MZ0bd1mA6+kAYiCOpGG/cQHP77xV
         oASt21yLYIGhyxl2V0LGmcTY4e26Yeh/Famx19dGfbRJv4rDPDCGvXfi0hUFpUsfaivY
         xzbEBh6Rox2qJa+BfT8Z3dSmjIVV9aehs1lvmE4vT7kRdyezkhhprhY6F91y+VC86gQU
         E6EWmRlA6LtOBJpaxDlPGO66kTVWk0VVCMVWi78OEY0/I4pGOGfBdCHfwIejSBaasXoj
         lMFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3n0Lcyc1E6U5kOSp/cuZEnd+vpAUK1VTP4jgZYMTyBw=;
        fh=hjdCilIx4zlpE3LcGhHYxOILNfeTgnoV5vShJ6IwpEI=;
        b=ZLbIVaRcR+gJbBsHi/1xKs3M0fzcgTol+x1Zj50R+sOLaCCPuDiPFPNxmdmQM8jiXI
         oSORmLnoejqoOqjDo7ueZNahTYm3s6o0hxS+QwdJ76+Luu0XgnXCWqUGxkNl3f8mTUph
         zMpS1A+3W1ZHzAqFubtCHzlnR7niBQX4mBqhQjaP2Fkp8a5pfyggyrnG6Q6aRWFjwJ52
         nfY7njZbiTzDwp/EQAieXnCo7dn/y7MUivfrMUXXDj7SgsSzz4jDiPUERyaz8D+fLevL
         yHDTIyz16RtFVgW7JtTb+1s4Ux5S1m0qzV02SgVxKxiyp62aQGzJzpPjno29IU/jwLrM
         uNIg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796849990; x=1797454790; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3n0Lcyc1E6U5kOSp/cuZEnd+vpAUK1VTP4jgZYMTyBw=;
        b=qk6mDRM0jg6/pyXl8FI04BJ5u55DYf1TMF1bxZnDwc+wzNdFvYLL3FIhgrmG3AOCUu
         9JAn/JQ2RCTr1lbq+8DMN+9FaqosqfA+HlY/+vqdHjvinmSvC64ZcduyMpKV9UEi4MYe
         4X9yloSpSnOLHSWvgvaxNOZ7I36i57diULxUNYzDG8GmF+8N+x+3ftlYU3vg8byS/VWe
         FRMP/+Vk67xq9oPbb25jE3ZKXzAEiEXGQX0Klgoin0K1HsrYZTaISW6iBDTaBSRgwKic
         DqJnmbxwCEOtwOCIc47gWnFS0ZIJPj3GLhr1iL7/EsCpGUoxvaUVbHM6rC/cgFMkzW44
         l0ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849990; x=1797454790;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3n0Lcyc1E6U5kOSp/cuZEnd+vpAUK1VTP4jgZYMTyBw=;
        b=K71LA1nIP8sc5spyi1Obh42Y0j/U6UZemYCaWTvxGzqWPO4OuhWiprYqwXkR0CLrph
         yxaeJbehkY57Ajg+b6lGCnY2Wu801U5pudsF0XL8W/ZCk+Sux4TXesWpBmxDUsTlZek5
         U/Yuoff0OTVe3V0l859aN20RObEwvqCICSvzjtRLW2n0bLDiKdsZWbTGKJ1OshisQuLd
         g0TBE0FyddOcV4CXNaIwiYpQk5SP53chonsw0yUUZpUOpJluHA0Luk0BYGNi6mC7OAM5
         5xGOwjTFgS0BVwGyUxbCThiQSbl6EgaiT8uSw12bt6yg+1yVxRzyQNa+yZ/7SrCazqm0
         Fn1w==
X-Forwarded-Encrypted: i=1; AL+hErE7BqwfDOkvvaPFT/eIZJXHspsWU6TCsmJVH6mt7O2BkgPC4q/ur1iWikSRQ+LTUGrHe6c=@vger.kernel.org
X-Gm-Message-State: AB4q+uHeKpuTsI6WP6ycuHp7TeNb2gTNvHMcsoS0jDRHni9y63RJ9Yq4
	N5OO6e/eyVEjH8gTQBKa533/RbzmcdJrBcKND0PyxSCF8p2YB5jJt0anFoI/mu1SeEIEGeGw04l
	w65TQ+k6J0aHRB2iGDhcfxYPoMLAU/HWHMI7auOL9XO+dQNtf4KX9LKfmL2YnkxkvN1cyQg+wpg
	rTc6nfYwNxlmiCd1u1BCpMyTG3he8R
X-Gm-Gg: AZFdTZcr7B+5AQ0tPSEXQcvbvPNa+/WERlrkMgubxiOFND4qN9EuVDPUBK3ocnCatxi
	/5S6iJefyhjHhufQeEU1PIRysnUXnE90NqHRNJXxH3Ph21LsxGMq90AL+0q9DOokG2Ilmyg48Qk
	PBGc06uIKIUNhDqqffA8c7u9CIY0IIImoJat5I2hOsk5XqEyb+Dn0UDURk8DvINIrZNJq/1WGi+
	jzgXWfIRyjh/xJ+Lc+pzATQ7pekdTP9gQjaMai/DERD0mlz+eZCu/wgQmU7sYhigJA13SDz7FDs
	RjxSxSPmWY772BDaZhJR
X-Received: by 2002:a05:6a00:420e:b0:8e2:37b3:cb5 with SMTP id d2e1a72fcca58-8e4fa61f203mr4357252b3a.4.1796849989796;
        Wed, 09 Dec 2026 12:59:49 -0800 (PST)
X-Received: by 2002:a05:6a00:420e:b0:8e2:37b3:cb5 with SMTP id
 d2e1a72fcca58-8e4fa61f203mr4357237b3a.4.1796849989378; Wed, 09 Dec 2026
 12:59:49 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <58dcd595e3187d335e103a042d196cb7@panayotis.com>
 <au0VAbk3tXDy0p0W@google.com> <CABgObfbXhR7i2Xj=sqky3CJbzWeneywqYUAfW4EUqQnhcj4=TQ@mail.gmail.com>
 <20261204001211.6628-1-dennis@reusswig.codes> <20261206222432.2490-1-dennis@reusswig.codes>
 <227b820546d234e33aa49d40a6a5b293@panayotis.com>
In-Reply-To: <227b820546d234e33aa49d40a6a5b293@panayotis.com>
From: Paolo Bonzini <pbonzini@redhat.com>
Date: Wed, 9 Dec 2026 21:59:37 +0100
X-Gm-Features: Aa3M54rMuEv72Kz1W_Khif9b5av2ofaF6I8SVMdD7qY-LR9zxGHIRQDdOY4iX2c
Message-ID: <CABgObfYi_txKvW-kL=OR_88FutERiHVAWuQSauxx+B4tGNbU4g@mail.gmail.com>
Subject: Re: nVMX: Windows 11 with nested Hyper-V fails to boot when MBEC is
 exposed to L1 (7.2)
To: Panayotis <panayotis@panayotis.com>
Cc: =?UTF-8?Q?Dennis_Reu=C3=9Fwig?= <dennis@reusswig.codes>, 
	Sean Christopherson <seanjc@google.com>, kvm <kvm@vger.kernel.org>, Jon Kohler <jon@nutanix.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Il lun 7 dic 2026, 22:51 Panayotis <panayotis@panayotis.com> ha scritto:
> Tested v2 on kvm-x86/next + the QEMU patch, Windows 11 with VBS + HVCI:
>
> - hv-evmcs on: boots, VBS and HVCI running.
> - hv-evmcs off: still hangs. It boots with vmx-mbec=3Doff, so it might
>    still be MBEC related.

Please test https://lore.kernel.org/kvm/20261125155819.408795-1-mlevitsk@re=
dhat.com/.

It is not MBEC related but, like CET, Hyper-V only uses APIC
virtualization if MBEC is enabled (and eVMCS is not).

Paolo

> - KVM selftests (mbec, sss, cet_caps) all pass; cet_caps failed on
> 7.3.4.
>
> I can send traces of the hang if useful.
>
> For the hv-evmcs "on" case:
> Tested-by: Panayotis Katsaloulis <panayotis@panayotis.com>
>
> Thanks,
> Panayotis
>
>
> =CE=A3=CF=84=CE=B9=CF=82 2026-12-07 00:24, Dennis Reu=C3=9Fwig =CE=AD=CE=
=B3=CF=81=CE=B1=CF=88=CE=B5:
> > Hi Panayotis,
> >
> > v2 is out:
> > https://lore.kernel.org/r/20261206-nested-sss-v2-0-851d1ce6f418@reusswi=
g.codes
> >
> > It fixes issues Sashiko found in v1; please test v2 together with the
> > QEMU patch:
> > https://lore.kernel.org/r/20261204-vmx-ept-sss-v1-1-5059141bd197@reussw=
ig.codes
> >
> >   b4 shazam 20261206-nested-sss-v2-0-851d1ce6f418@reusswig.codes
> >
> > Thanks,
> > Dennis
>
