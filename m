Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460372;
	b=S/01YUq7I2ctGmn+OBHHu2U/mdXr6SNVPd/pHLNODf/zatkiIYW32OKwtVA2AyYR3+x2
	 bSjookaoeN8dZpOQNdptd1uQyrDSLxZgjMokasXCJndEIq/JPzx+gtb2DqhN9X2tCvKYs
	 FzHwxOTc5hp87keNkMY56BSd1H4ucTehwbYxZrM7f11BL3TNy42CVdvmit1WVBc/5Z8zV
	 IFkSLPTmsADgLrzUsvzclfBSWlmX/fMNRuuFW+cE9pCWklveDBJYTcou7528mKzoNa79T
	 SQzMCgX4Ufu1kMikCeYGGHo7qaMIeKiejaC8zIGNNWbbl3S9hUwIa+29aWeDLJ/43Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460372;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=mvzlKPkPWPGsdTfx/eSC3GOevvVkJBEJQQCatibUCo4=;
	b=iPLSkS7l07QczQEvi83jEJLVzIeWKxsnIRDlO7CZuVGA1kF5v677+sNMVihlfe/ZowVA
	 llBRGr0W2rPQiQqZ3oiwW9gBy41VXnTKiF7pFnz8vMhUpmrjWRRmZ/MTnxnowXgWkqWua
	 R1p99DB9G3UmswJzU4ysBW4+MjRs+eY/uxtcPph9tIhUegENYJZfrYkZBuH8zDNA9GUSS
	 9GArouqL8Ya82tbtFnCBDdMZP47kzKED1srDPMKVIuMTZAhSey5CJv7+HxBLFquKbtJpj
	 YZQ8lj3+0Ag1amI1KXIyn6ysdZDSCcn46EscMnfk2io01epVJ/Jazgkcru9vY67QQfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=m5e38fPr;
	arc=none smtp.remote-ip=209.85.215.199
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BFDD606A336
	for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 22:32:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BFDD606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=m5e38fPr
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdb8c46e240so70555a12.1
        for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 14:32:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797460371; x=1798065171; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mvzlKPkPWPGsdTfx/eSC3GOevvVkJBEJQQCatibUCo4=;
        b=m5e38fPrfimTnTAcUoH1Jl9Rq4CvXWFSRABoBY2j8BsBRNHZM6LDQfPb5kyQQoSemv
         39pusXe1hbV1hrPR5T80/pq081JQ1d8u6cL6u0pk0jZrpKoygzAq0NjT3E+KHea98vZ7
         TauFnOBOq075E67pnmE0B+FweRGx8+8BKhtuBHVoJQ8118ZNlETQ3fqvS7UvzSyLL8NO
         g6QDwX1dU+wKeEFksVdcQ9tO4IrIAddVPWiblgOj6WXjfJwXUBJHBidd9kAK3u7BTt3J
         rV6MXlGUvnfB7NIx/Eb9kxol35PjbpWDKTKxtKwB6sVndjkai74m38Mo+72YylOGJFaM
         Q5BQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797460371; x=1798065171;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mvzlKPkPWPGsdTfx/eSC3GOevvVkJBEJQQCatibUCo4=;
        b=D/JDR0YaboQv15oVYsb38NNRQ9RX3SXSpGBjJFe5Tc48Oguq05bA+8BViJn+54Z3Mp
         GD8LP8+dk26fL50sT0hKC1x4xdNKkW8ri6/fndRlkkgXClQVDoFBPkUsR8YJjgtPIiDs
         lao7qMeO3LG6EoUMzOxKyk6slcGD0qbjkNvUDTibD2yQoxDjZ2tT9E/HV/w7IShwjRNd
         cT+m14xqRqmhTzuh1clHdwSqkFDIEIZj4a1e4n0u/1rF5Kd+AMnj/WmTUN5PWMivCKe7
         LHL+T0p/6Z71uTGPsbMF5R6eu7kck8CVq7/TKJ/DD8QwtKX66zvwd8lzVEu/YI2kZAqI
         JQTA==
X-Forwarded-Encrypted: i=1; AL+hErG7BOhQh34zBvpoB2X5wfcVO0T8i0+do47UsTa5vB6KZe/CMU1CEKMizX2sKlKVEhvBu7Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uHN/h3EyMeJ9R3b6zyy2XFP9uI6AKkhblFXxLO3zO77OT6KyiKi
	G3KI3JziPBemm5d+VxZ8Yf0CF89Aqx1AAwbb7hsokFBH4M77O5VHgwsvFPXYYdNkTisPOufNuIw
	yObDfIA==
X-Received: from pga4.prod.google.com ([2002:a05:6a02:4f84:b0:ce1:708c:b9f4])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a20:958f:b0:425:7c5d:d6a0
 with SMTP id adf61e73a8af0-428306f5163mr4411544637.49.1797460371291; Wed, 16
 Dec 2026 14:32:51 -0800 (PST)
Date: Wed, 16 Dec 2026 14:32:50 -0800
In-Reply-To: <874iccoq1m.wl-maz@kernel.org>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261014162126.964330-1-maz@kernel.org> <CABgObfYVHtFGopM=vCY2vt2N-CON=_5BN4YFiZknwvyrgP5mfw@mail.gmail.com>
 <86qzhs1ay2.wl-maz@kernel.org> <CABgObfbkbEY_MuD7Y=Y1GYSrHjp=nKfE8-Vy+QHqKMyCVurJ9Q@mail.gmail.com>
 <86pkxc1acv.wl-maz@kernel.org> <ayLFJ7nnvZYeYCsR@google.com> <874iccoq1m.wl-maz@kernel.org>
Message-ID: <ayMRkl6no-xIeC3V@seanjc-mac.roam.internal>
Subject: Re: [GIT PULL] KVM/arm64 updates for Linux 7.4
From: Sean Christopherson <seanjc@google.com>
To: Marc Zyngier <maz@kernel.org>
Cc: Dmytro Maluka <dmaluka@chromium.org>, Paolo Bonzini <pbonzini@redhat.com>, 
	Amit Machhiwal <amachhiw@linux.ibm.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Colton Lewis <coltonlewis@google.com>, Eric Auger <eauger@redhat.com>, 
	Fuad Tabba <fuad.tabba@linux.dev>, Gautam Menghani <gautam@linux.ibm.com>, 
	Gavin Shan <gshan@redhat.com>, Gokul K <gokul02k@gmail.com>, 
	Hemanth Selam <hemanth.selam@gmail.com>, Hiroyuki Katsura <hk590@cam.ac.uk>, 
	Itaru Kitayama <itaru.kitayama@fujitsu.com>, Jack Thomson <jackabt@amazon.com>, 
	Jiaqi Yan <jiaqiyan@google.com>, Joey Gouly <joey.gouly@arm.com>, 
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>, 
	Jonathan Davies <jonathan.davies@nutanix.com>, Karl Mehltretter <kmehltretter@gmail.com>, 
	Leonardo Bras <leo.bras@arm.com>, Like Xu <likexu@tencent.com>, Lorenzo Stoakes <ljs@kernel.org>, 
	Mark Brown <broonie@kernel.org>, Nina Schoetterl-Glausch <nsg@linux.ibm.com>, Oliver Upton <oupton@kernel.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Sascha Bischoff <sascha.bischoff@arm.com>, 
	Sebastian Ene <sebastianene@google.com>, Sebastian Ott <sebott@redhat.com>, 
	Shen Yongchao <grayhat@foxmail.com>, Shuai Xue <xueshuai@linux.alibaba.com>, 
	Stefan Teodorescu <fane@google.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Steven Price <steven.price@arm.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Tharit Tangkijwanichakul <tharitt97@gmail.com>, 
	Vincent Donnefort <vdonnefort@google.com>, Wang Han <wanghan@linux.alibaba.com>, 
	Wei-Lin Chang <weilin.chang@arm.com>, Will Deacon <will@kernel.org>, 
	Yuan Yao <yaoyuan@linux.alibaba.com>, Zenghui Yu <zenghui.yu@linux.dev>, 
	Zenghui Yu <yuzenghui@huawei.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	Chuanxiao Dong <chuanxiao.dong@intel.com>, Grzegorz Jaszczyk <jaszczyk@chromium.org>, 
	Vineeth Pillai <vineeth@bitbyteword.org>, Aashish Sharma <aashish@aashishsharma.net>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026, Marc Zyngier wrote:
> On Wed, 16 Dec 2026 17:06:47 +0000, Dmytro Maluka <dmaluka@chromium.org> =
wrote:
> >=20
> > On Wed, Oct 14, 2026 at 06:05:20PM +0100, Marc Zyngier wrote:
> > > On Wed, 14 Oct 2026 17:56:40 +0100,
> > > Paolo Bonzini <pbonzini@redhat.com> wrote:
> > > >=20
> > > > On Wed, Oct 14, 2026 at 6:52=E2=80=AFPM Marc Zyngier <maz@kernel.or=
g> wrote:
> > > > >
> > > > > On Wed, 14 Oct 2026 17:30:50 +0100,
> > > > > Looks pretty good to me:
> > > >=20
> > > > Good, applied (I idly wonder what the x86 maintainers would think o=
f
> > > > KVM growing a memory allocator...).
> > >=20
> > > If x86 ever grows something like pKVM, I have no doubt that this will
> > > be a requirement, just like the whole caretaker thingy will eventuall=
y
> > > grow into a full-blown hypervisor.
> > >=20
> > > Bloat knows no boundary!
> >=20
> > FWIW in our out-of-tree pKVM/x86 implementation we are not using an
> > allocator like this. We keep using the "legacy" method that arm64 used
> > to use, i.e. the host allocates contiguous page-aligned memory for
> > hypervisor's structures and donates them in-band in hypercalls. For x86
> > use cases (i.e. without TrustZone in the picture, etc) that seems to
> > work well enough so far.
>=20
> If you don't need it, that's absolutely fine. pKVM/arm64 has the need,
> and what it needs it gets. It is that simple.
>=20
> > And we couldn't really use this arm64's allocator as is. Dynamically
> > mapping and unmapping hypervisor VAs to arbitrary PAs requires flushing
> > TLB for hyp stage-1 for all CPUs immediately upon an unmap, which we
> > can't just do, since on x86 (at least on Intel) flushing a remote CPU's
> > TLB requires sending an IPI to that CPU (or any other way to interrupt
> > it), while interrupts are disabled in the hypervisor.
>=20
> Sorry, but I can't bring myself to care about lesser architectures ;-)

LOL, love you too Marc :-)
