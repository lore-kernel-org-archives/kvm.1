Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797610632;
	b=3sMs1dYo+QgiNW4MjWDIe2DRLTIUevgmrFRXyNsg54hBmJYn7iRsQezXs84N/R/NfpNq
	 6BujKKXFyPAy9XcXhML+OSDWxs0LOiaEOw+9UZklg+Ctfi5t8qaPU+zirjfFcKwuvSrbs
	 C18Own9jHuKH6o75Qm+VVWORO3iFYq7KONInGHNxPImGM4dD2psAtW54rT6cUuloQbWEB
	 nacfKaZ7GOg39O7sOpsNFtcEO0XakOmx4xW1sYfo56WHgL/O4F2ZNgxCBqFpLlUcJldq4
	 dGIuJizhH6FN+j6jZTzDpd9vlK5sSujboIESrOgUFJm29p+hYGZ5ZB7eS213QfwU3+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610632;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=YxRdHjNhSi8jrmm2vWCjO8ugvcrJgOnwAEr5224bdmQ=;
	b=cp92MlsQVL3vEfz8JYTJrBAisZ9zfZpVohVJBzwD/9qrVzUagI/jccQ+P+eDeGgivPbE
	 nJdVT02jzLFTIYE/3rcsJqwwDT8na5Wgmtm5Kklhjp7SrkDnRXaA2wwL6oZK7GWphKw7d
	 hp/7wzwg2APaK8NZsBqJaWpsUg+b+AYQfctkZTDe5AquHHikiHBYRUzm9A+fYMv7btfj6
	 rvdSum0y5f4Quo2MmwfpbIbq4fy8pJzDKUAjFjU2Vt0M/cNo1eI3JUlMjdzdWSvZqfGtg
	 0eT3jc+TK4G1+b9T0LjRtlPgmU24tg2fNhUNH2/sQ0MC7DYvNMyTIOas2btzSCb89Cg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=buSWAfme;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=kIkhTRCp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E765606A32F
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 16:17:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E765606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=buSWAfme;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=kIkhTRCp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797610630;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=YxRdHjNhSi8jrmm2vWCjO8ugvcrJgOnwAEr5224bdmQ=;
	b=buSWAfmexLPvRDZJa9+I+VySV27uIPdRt6sWnHWWrKO+pxhZo589Xz528rmxEtpwxeUuk3
	n8+AUKibqMOMTBkTABjEspvn1XzjUlduZZ/YUSGYO1gbVCmoxH0tuq3KPrJWNVlISBgam+
	FNsHW+dQrCfR526MO5oFuDXmNNT2WsQ=
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com
 [209.85.214.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-167-A49Pxc9gNPOynGGfvHY4Bg-1; Fri, 18 Dec 2026 16:17:09 +0000
X-MC-Unique: A49Pxc9gNPOynGGfvHY4Bg-1
X-Mimecast-MFC-AGG-ID: A49Pxc9gNPOynGGfvHY4Bg_1797610628
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f57e02b289so2353615ad.2
        for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 08:17:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797610628; cv=none;
        d=google.com; s=arc-20260327;
        b=hbjyEjH1xDxVCf7cJX+WUaE/liFg3g2uOQk+8llH1klVCo4VGiFviVQdLpnsJXtkuN
         NqOFtey2JCCdSu3Iex3+CCZgTy15maBbVIhr7jRW6mC92XY+J0Q/wJc2Dmz8KF+2apyi
         cegKGkVbsifrf35O1VtXQ46VJJ1XT6A0PxCzwbb5/drZm6xBstlIS/vbpWaE0WFngUoW
         nwR5ZL81UoIkMCzdcL2NR4oHd+jag5Pt5AeQlYQfALs9u7HkTi2gpI67tuJQK5G89yFl
         4O2rcvMiEhAeAOXipChYePzrPA/9cSR6CoCS0Eohow01O2dJWinWowUZa+xUao7WiDzK
         WJ+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YxRdHjNhSi8jrmm2vWCjO8ugvcrJgOnwAEr5224bdmQ=;
        fh=+p/jkk2ytURx25dpq5JjdP6YzctoO96J+8llXBDrP7A=;
        b=I4GNAMncjvOKbCOc5pRoqB2nb530tUzNxBCd/cdOCZE5Y5VUdW9zcjHJBAetcxhwYe
         pGxRQ6lhBL1Qk1YS3pYb3ahNh8k7ejh07z+VSy57UGDfxxpHWUKswcHpI2ty4G1/t2tJ
         YTHTz/DduSd5xtX25VLCOa3AzJZ903DvX6XsBtgnqCN2627ep5bkHygeDe+4yn6mcIQ7
         fIEzypmg+3XyeBA018aMNpXc2HfUQWg0RDh9mgAMry7FAUWG5dhOOT1gCCYR80TGhA65
         2XTfFUzgV59DdLbQQkyUyu/ghhRpyrXfCjIqITvzvnAoUmM9OZ9/40B8Dt1qLpEpGhXf
         x7eA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797610628; x=1798215428; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YxRdHjNhSi8jrmm2vWCjO8ugvcrJgOnwAEr5224bdmQ=;
        b=kIkhTRCpdd4h+3lMFwSA4YFn0wo53p5qcCtdKwYWuUvV1czvuJPnCB5cBh1S/PhazE
         JORINogk+4VlDtntZ3K07RGS1JcPmVj7bUvU9mbPnVPaw7LHKqzqnIV73SjUMfdUCv/X
         dGUXwS8Ppodr2klHm6yzHGNzhAxXPdc87KRdUQvPQqFnhkuGMFlo2GKfaxuhIEWMv3/q
         g9FavWuvOI7Dr/AaLKrlUUhCRH6HLJ63Q+erndz/043Xpmm8WdblU9OC/iP7vkQSGxR7
         71qLT2i/3HfOX/kcUbD6HT6kTVtUMPWQLvOaTMdBTT8ruUF4pyJqitcVbouudPjYOS1a
         A1nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797610628; x=1798215428;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YxRdHjNhSi8jrmm2vWCjO8ugvcrJgOnwAEr5224bdmQ=;
        b=XKEwy8d3BJr9zqhNDWDLRnVbmVKfeCkdPek21/uRmpe7SLTsj/iIue0OAOeBwQFJEv
         Koikp4gXLevd/N+ItvQpkpjFODpBsT/pWbepT2JoSq3bsOifyORBTLR7Op3qnQP3aFHc
         tUz5x/R/bcSiUqS4KHRmi7AWv+leDWEwgCqvwJ4VnUXp7Ffnm5vqY6vyVoLICpNTAOwZ
         EaAFjN3XBSN9UA52Jwq2MlRKZ/d7dSEMfF/XoiIW/qePj4yhQkkfgmkVCSRkm6r3xro5
         oX/+Q933LWpzkpa0es4nt1sk+OPScVxsi4H53yVYEnHthHaEeq1DuZyzXqq8i94RcL5c
         7I4Q==
X-Forwarded-Encrypted: i=1; AL+hErFVSHq58p4Ykfjj1vSatuMB+ualCfvza/qQcEaegAMHHdzDjjsUPO6zAfuQ0p+3QEJHEq8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEqxWqNq6ZHED+7e9IqdK5IBp2ZH+QHuqT2iTl/AD26DhNj/QL
	4YOOsf+L7Db4BOC6QkvkaqeGiRkt7wixv4x+5l965GsUmj7n1T5TAK6R03dL2Io8z/lTznv+xg/
	TUDvvas3SoVSbWXJ7HZgDCmhwmaWVDFfVY4gvn/XHTStFFAgAeCMLpUsKBEHbCMx9fVIjAllNQA
	PiuIJBEQ2uWfLQlyH5bV1lqZqe3DTZ
X-Gm-Gg: AZFdTZcu3XmRc7QrUs8ExFC9DovN7SAzN5J7AugvQHZsnsJG89J9SQ+JDKMsWbM9rNn
	JtIDFLwpYfjMQUMptK3hKmh9G16HFlgDue0IIqhaq0x31g3KGdacQs2j1Z9cbSyVnH25kYsvxgg
	QJ8GM/QZmaMwVHup/PZbvnGIP0pXkogFDVdgVbmETCWhgn7JvYlqdBVJEbPa23qqxQ+bqopDNCj
	GDr7UHjaxHujwxW8Yump0eZ977NTupMs/pWElxW2FlS/8p0QtuNJd/EgsR5LghkSj8zbPkXares
	q4nW6GLuAAdqWjZD7kw/fGevtUucrbs=
X-Received: by 2002:a17:902:cf05:b0:2f4:984d:5746 with SMTP id d9443c01a7336-2f5488e278amr59054345ad.8.1797610627891;
        Fri, 18 Dec 2026 08:17:07 -0800 (PST)
X-Received: by 2002:a17:902:cf05:b0:2f4:984d:5746 with SMTP id
 d9443c01a7336-2f5488e278amr59053875ad.8.1797610627453; Fri, 18 Dec 2026
 08:17:07 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261014162126.964330-1-maz@kernel.org> <CABgObfYVHtFGopM=vCY2vt2N-CON=_5BN4YFiZknwvyrgP5mfw@mail.gmail.com>
 <86qzhs1ay2.wl-maz@kernel.org> <CABgObfbkbEY_MuD7Y=Y1GYSrHjp=nKfE8-Vy+QHqKMyCVurJ9Q@mail.gmail.com>
 <86pkxc1acv.wl-maz@kernel.org> <ayLFJ7nnvZYeYCsR@google.com>
 <874iccoq1m.wl-maz@kernel.org> <ayMRkl6no-xIeC3V@seanjc-mac.roam.internal>
In-Reply-To: <ayMRkl6no-xIeC3V@seanjc-mac.roam.internal>
From: Paolo Bonzini <pbonzini@redhat.com>
Date: Fri, 18 Dec 2026 17:16:55 +0100
X-Gm-Features: Aa3M54qFUM6KjC_c0zEXp-zFBy9gVzHh9xgrYv_WdJ_xsQvKbMPpG1tj4yZyU-I
Message-ID: <CABgObfY5t6i_a2Vxmx0dpEMWcvGbxN86tFVnoQutHfiMrOjr7g@mail.gmail.com>
Subject: Re: [GIT PULL] KVM/arm64 updates for Linux 7.4
To: Sean Christopherson <seanjc@google.com>
Cc: Marc Zyngier <maz@kernel.org>, Dmytro Maluka <dmaluka@chromium.org>, 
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
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 11:33=E2=80=AFPM Sean Christopherson <seanjc@google=
.com> wrote:
> On Wed, Dec 16, 2026, Marc Zyngier wrote:
> > Sorry, but I can't bring myself to care about lesser architectures ;-)
>
> LOL, love you too Marc :-)

Pulled, love you both and also the s390 folks, even if the result is a
69-patch PR.

Paolo
