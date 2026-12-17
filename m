Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505005;
	b=30oVL13BKtrPvn31t1UgdRdo7wKovjde06DclOFUYpEff8x3M52iOcA+n5StBgsgZ18z
	 6yKn0I0zod12PgMELBtDb5VhnajqFJC76yNKfEIsHm+UjHfSh6xPJlsSB7mrdUrB5l+qR
	 yyZQ94p9C5q+Hga3LM0u6RhI9cg/ZLV9jjITwOg/QJMo54SuMhBF1FStfC/VXij4NGrUs
	 ijvZBo9MGhQ4o/DlGO2eK0boBPiYUn2tiQcwvlB8zl9TOhBORjoEHkKBuDP93COhKtTRp
	 IvjQT+uxmhfkPYh5QqfRd2FwdeoKr10TfuA61Y7kZIB7htD34zQRn2a7mif7bz1cvHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505005;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=E6KaGrrR/fi+fWM1jp0NXer4ABiyn6LHwAeWc1FeN1k=;
	b=t+ZSDyuLROs8CWpVjIVaYJYIxDuB3I9IenLof7LvL49sW1RqPWObL9N7Oyr0kc4y1L4n
	 Ccp2nVNPiWTxG2FUI1AbqFZxYQU2DyrIserOgG6E4MeRx8jigwSCldLiXl5HGieslkE/K
	 Ri90WplaGt+sJiMy+AOdHKRyl+0mzjHfKDXAcwzyRF3PaQhHUhg2+5z6L2Ot+iV9979Wz
	 kRsTpVQ8Rnuf3WNMBDcrBCPBUm7e9qNWsxV57cTeQ9XvT2VfkKnracBtnPMulWuLw7VST
	 FetONfHsj+P8Ws4cnSw7QzzR/mIBFl9RyvJOhCAMmUcfhGASeASnllbT8VClCW+EuzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=jLt1BHMK;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D778D606A32C
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 10:56:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D778D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=jLt1BHMK
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6bc91681ccbso672212a12.3
        for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 02:56:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797505003; x=1798109803; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=E6KaGrrR/fi+fWM1jp0NXer4ABiyn6LHwAeWc1FeN1k=;
        b=jLt1BHMKJIVSqofDihW/Wny7FS3Fqcmu9xS/3C9AyLnUPhgCsinJq4Ss7kkVUz3PQM
         K4YwXefaiQDtqtiUuO99jtb+FgGepm/sJbLndfyvRuwDd0HecHZysL/z7ncWbUZCwFH5
         7LZ/0/deqHZFpCQ8NWOgWav/AXuGDYevRbIT0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797505003; x=1798109803;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E6KaGrrR/fi+fWM1jp0NXer4ABiyn6LHwAeWc1FeN1k=;
        b=fS3kSQH8sSvjlw9skwWHmgzSefaFCbFn7KG42hKRcqbju7nDeK4W2uxMNtK6B5opDz
         PyLd48mNeI4IlFWmSknJ0diTk/NU3S+EYZHpOmreIMxhEL42+9NAjtKwyM5e5Fg8eisa
         6li6ac/4YaCHkKDRKpKPOB3TwFmbECbIh42IxwxDfEAD8mYm2TlCnlXa6Wx/oCPKw3Tt
         LQSWJwVag7ontqQVXjc3S4T/L3H6VjbhMDTLXbVnL8YNlo7hc0D1yx/XdbmQr/s4WyGH
         z5jxOrU8GVgt3KGBlRRVEM26DDOS3MH3HGN13VQmXCy1IE0JgW4fAQx0/r4O1jGw1u4c
         auzg==
X-Forwarded-Encrypted: i=1; AL+hErFjYkvh377C9fRPxyGsaTdIzUQkylbZ/4JRrNIkODTt1PT5cjt7zBhepBdVj1Sp4ixKt8g=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVD1aqPlL7UjEWUID0IGv0Gj6WY5RIe4QjGIbK6oipVWKRTeyd
	iInE5I49XBkcTsKPn4gJjhMrZKYPJc0wiqT63/GQBVyOtR63DbesUgbdbcJ7jnewXQ==
X-Gm-Gg: AZFdTZcBgAfnbQ6cgzi+7fKWzlm0nYevfFLQ9RvhxSq1YBTKKQ+E7GT6Zy6KtUyDOd+
	NGuoPI1A5NNIRuAQfV0xrS552kKb0eHvIVvbtGDFIQjlNhcmgcbaaxVddCeG3Dd52w4V1HSu3Vp
	YAzExHQ+20T+va3BwHKl3auebVS/l6AYkCY5vZ1ZQ/455psx9JQYIUSDjKHD+KWPdOHlc1B4GXl
	KoeOKIXcyLSDOjeNbbGj0OGfOB/qUGPJmFvZ/FTDuoMkI3fmZ7fC1ciViQhDlCKAzlpw5f0953J
	glCOeB95Ecx34AyyduxNG6Ic+YryubY6m/VHKK7m9rjqwriPrkRzp2XCOkuOFvyL4YqaKkN4C5b
	Bk0sc84dPdOjjFc4KeIUjt7CgYBmWz5ZhNoIVKVNFDn6pXV5e8YQ7d4MB2SPKvNgMz395cpNQtg
	uCqjLpTvMttMTka6fB77udmubSXPnAxoXuEJbxP4rufkADcZ1MJlgPvpeAzS+sCXqUZCLP1yaaf
	KVm86AtqI6wyBpjAfuDM+yxU8/p9aKgevXYNJuCvn74UuwoMJ5Xwsm0t/UrGhPIBZO6f3imUQKt
	DN/s6p8QFJaHEBUbbYgQ4WnH3OleE9XrexcofCyy/xKp8dJZ1CMm
X-Received: by 2002:a05:6402:a6d1:20b0:6c5:ca00:5d99 with SMTP id 4fb4d7f45d1cf-6cb364418e0mr666487a12.35.1797505003094;
        Thu, 17 Dec 2026 02:56:43 -0800 (PST)
Received: from google.com ([2a02:a31b:20c3:6680:a24:689a:8e14:1cdc])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d7f8bsm2721651a12.31.2026.12.17.02.56.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:56:41 -0800 (PST)
Date: Thu, 17 Dec 2026 11:56:31 +0100
From: Dmytro Maluka <dmaluka@chromium.org>
To: Marc Zyngier <maz@kernel.org>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Amit Machhiwal <amachhiw@linux.ibm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Colton Lewis <coltonlewis@google.com>,
	Eric Auger <eauger@redhat.com>, Fuad Tabba <fuad.tabba@linux.dev>,
	Gautam Menghani <gautam@linux.ibm.com>,
	Gavin Shan <gshan@redhat.com>, Gokul K <gokul02k@gmail.com>,
	Hemanth Selam <hemanth.selam@gmail.com>,
	Hiroyuki Katsura <hk590@cam.ac.uk>,
	Itaru Kitayama <itaru.kitayama@fujitsu.com>,
	Jack Thomson <jackabt@amazon.com>, Jiaqi Yan <jiaqiyan@google.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Jonathan Davies <jonathan.davies@nutanix.com>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	Leonardo Bras <leo.bras@arm.com>, Like Xu <likexu@tencent.com>,
	Lorenzo Stoakes <ljs@kernel.org>, Mark Brown <broonie@kernel.org>,
	Nina Schoetterl-Glausch <nsg@linux.ibm.com>,
	Oliver Upton <oupton@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Sascha Bischoff <sascha.bischoff@arm.com>,
	Sean Christopherson <seanjc@google.com>,
	Sebastian Ene <sebastianene@google.com>,
	Sebastian Ott <sebott@redhat.com>,
	Shen Yongchao <grayhat@foxmail.com>,
	Shuai Xue <xueshuai@linux.alibaba.com>,
	Stefan Teodorescu <fane@google.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Steven Price <steven.price@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Tharit Tangkijwanichakul <tharitt97@gmail.com>,
	Vincent Donnefort <vdonnefort@google.com>,
	Wang Han <wanghan@linux.alibaba.com>,
	Wei-Lin Chang <weilin.chang@arm.com>, Will Deacon <will@kernel.org>,
	Yuan Yao <yaoyuan@linux.alibaba.com>,
	Zenghui Yu <zenghui.yu@linux.dev>,
	Zenghui Yu <yuzenghui@huawei.com>, kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org,
	Chuanxiao Dong <chuanxiao.dong@intel.com>,
	Grzegorz Jaszczyk <jaszczyk@chromium.org>,
	Vineeth Pillai <vineeth@bitbyteword.org>,
	Aashish Sharma <aashish@aashishsharma.net>
Subject: Re: [GIT PULL] KVM/arm64 updates for Linux 7.4
Message-ID: <ayO_38LxPPR4GTQD@google.com>
References: <20261014162126.964330-1-maz@kernel.org>
 <CABgObfYVHtFGopM=vCY2vt2N-CON=_5BN4YFiZknwvyrgP5mfw@mail.gmail.com>
 <86qzhs1ay2.wl-maz@kernel.org>
 <CABgObfbkbEY_MuD7Y=Y1GYSrHjp=nKfE8-Vy+QHqKMyCVurJ9Q@mail.gmail.com>
 <86pkxc1acv.wl-maz@kernel.org>
 <ayLFJ7nnvZYeYCsR@google.com>
 <874iccoq1m.wl-maz@kernel.org>
 <ayMiXmS0ZSW2f4zp@google.com>
 <861p7guwxu.wl-maz@kernel.org>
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
In-Reply-To: <861p7guwxu.wl-maz@kernel.org>

On Thu, Dec 17, 2026 at 08:35:09AM +0000, Marc Zyngier wrote:
> On Wed, 16 Dec 2026 23:44:30 +0000,
> Dmytro Maluka <dmaluka@chromium.org> wrote:
> > It would be actually nice if we could reuse this allocator on x86 (its
> > implementation looks largely arch-agnostic anyway), if not the
> > unfortunate x86 HW limitation I mentioned.
> 
> Ultimately, if TLB invalidation requires IPIs, you are going to need
> to handle that one way or another, even if that means doing it in a
> very specific critical section. That, or invent your own RCU-like
> mechanism to allow the publishing of new data to the other CPUs.

Keeping interrupts completely disabled in the hypervisor (so that the
hypervisor doesn't meddle in the host's interrupts, modulo NMIs) is an
advantage I wouldn't like to lose.

We can surely do a deferred stage-1 TLB flush upon the next VM-exit to
the hypervisor on a remote CPU (haven't tried that yet though).

BTW this problem is only about hyp stage-1, not about host or guest
stage-2 (as we can always kick a CPU out of guest mode to let it flush
its stage-2 TLB).

> > A standalone sub-page allocator inside this
> > hypervisor (as opposed to relying on host-side page-granular
> > allocations) is not a prerequisite for functional equivalence to regular
> > KVM, it is just an efficiency thing, correct?
> 
> We're running VMs on devices that have less than 8GB of RAM, where the
> host OS is the epitome of bloat, where carve-outs and overhead of
> memory management are already frowned upon. At this stage, being
> efficient is pretty much a make or break choice.

FWIW so are we, with the same exact bloated host OS. :) We just haven't
encountered a case when occasional page-granular donations of a few
structs like struct kvm and struct kvm_vcpu were an actual pain point
on x86.
