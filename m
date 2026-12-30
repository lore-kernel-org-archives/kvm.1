Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798602311;
	b=0zOcvoDkOSP5aSinbFrAYVOmzGMnj0c+ACMcc5EvsH46LaE4Grd9lkW8vyQvHpJ4UryQ
	 5AyJ6CorF15kLqPbjM03GFSjnUSUze3uakl5wckzeTSzZ8CBAo3mrGxtYbGMrRl3Fd4kW
	 IrDcShwLhaEZXYOPArAdewXJXxoDoaYJJk1mQgYpDuzDtzA2UttZoPtEtFn/+Vpo4BMw4
	 yaVB+xpGmr/IcJVorgAUhayIvrITYWm7HqHODtNOHiwmO1N9+ABRh3sZg/soEV0SFXAJl
	 iUlOtWMYuNmq3pikkDDl3VghYpJq5yJgAD9HQiDlBpmZJT2NNbC6237vNV780J2tGwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798602311;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=dEEAXl/XX+lz3I24jrO1daTUj6/JpQ4U/gRbh85xJcE=;
	b=tbv7S4COjAaqOeqyqhrYVOEygvJ1qW9tyTva3ACg2KzKqB0WNxxZpIcdO3y6Fi3STVwr
	 WtUBLDO2xCj9PCJ8z30ulGdZYmE79irlJupwSYvdRH+IVNNKmKAPP6rRIQo4jdaVCm4o1
	 lSjb6mKjG0I2N+GFmJVGv7UENkvkxcLxgAtfH19ppgcj35WjprFUVjHQBDt52AROmnJsh
	 4KrEf4iSue6Moiv/cOwGLTAtdLcW5v40sMLpXVh+tAXjbasvgpInySpyVt7rYjkHR//Cm
	 ZeYq+OfRLQHSla8A2nhmAHPe0uu1t/l13hMG/bIM9AmjaJkJ71Gs/ZAk1OlZN3Lf5vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chalk.ai;
	spf=pass smtp.mailfrom=chalk.ai;
	dkim=pass header.d=chalk.ai header.i=@chalk.ai header.a=rsa-sha256 header.s=google header.b=jfnnwF0E;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E695606A682
	for <kvm@vger.kernel.org>; Wed, 30 Dec 2026 03:45:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E695606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=chalk.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chalk.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=chalk.ai header.i=@chalk.ai header.a=rsa-sha256 header.s=google header.b=jfnnwF0E
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-952e66f8555so836635385a.1
        for <kvm@vger.kernel.org>; Tue, 29 Dec 2026 19:45:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chalk.ai; s=google; t=1798602310; x=1799207110; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dEEAXl/XX+lz3I24jrO1daTUj6/JpQ4U/gRbh85xJcE=;
        b=jfnnwF0E0HwWG9ZeBz7LE6v0lbxtDDTRsoeRPmYFNOt35IJuOY9Gxcb3A1tfsTsDk2
         a6jie+ARIC2rd4PeNqEgOZzc5PUsqKI3FLYdtjYSMwJrXJO77u11ogqCF3iG1HxhNqex
         m51Q2C0dp1VNZWvNckR/F1V4VlBnQTybT5AWbnUYYmgNV3fsM9qrayB0v91XiWMGEjsr
         v/AJn+2PFG3zUDnkKSqYBGhG7hh4Jzh+ycLKR9vrliqAX3zhEgDqV/jG8rFSmZ7XvS/i
         yRn4xMdSzs5Diy7nTPQpz6hpPtpgYZlU6r1Cbkq1Ir08lU3hq2g4K6pnc1bsdo8TSSXQ
         XVpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798602310; x=1799207110;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dEEAXl/XX+lz3I24jrO1daTUj6/JpQ4U/gRbh85xJcE=;
        b=06CGqP05cYtMObdYTZ2ez872v5fQJfqrIm0Ka43mMDdxb/N7fYVzJP4qqECOdXnc2i
         Y5D5ZblWyL7IoP398SEAM22xfo1t+kauSC7zrispFWgVQPF2jFH7sZ1eqpO0WnBscGuN
         2MDIemKMs+liE2V7AZTeyG3Iu6fsLQOL4JEEatqSMxuxThVGWi+1931VuzxKkwTv8m9C
         k3VkkNIhGB9/yPhO36MCmGEWwXXF4UNSOnyXLNwtzcmPvYzDvhiXrgT69BR32Ox7gRqz
         1bWeElLAj6YNCAoo4AeBJhXhmqKLyYqvWnszLBzgUCxP/A5Y15fvHVCdo5TtuL2zUbbQ
         tiTQ==
X-Forwarded-Encrypted: i=1; AL+hErH3XhlrNaiMZI4tS19Uju4nnKDf/lfVOKu6OxvLDpk/dd4Qq+KC8nme/djOXQJrzJwWdx0=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7x3J7oX1FwVlSrqAH0iSgRf/L+cJrzCgMDdHAyNCibXdwVm29
	1RnA0DhoX5WgcRtF6kaGaMXy64C51pOQgMJECuNwlmjynvJJqRlpH1RyRrQmNEJQv60=
X-Gm-Gg: AZFdTZevgbS1h8cZi+uhcHp4ryZfgAyZShyVPDAEjEcuxLbBcINJuaKP13LCNZ5pMJn
	e9HjyeVwPHp+jY+eoxQoUayv+K2DnR4KtgU7mLbA3KigwfZx62JdAQlTXpzirJi6ZxCcFDUKq27
	KLrR59797TgFZLljkLze0CgBNtHl8WFSDHYrpcOxnowdWSyrEBi/7ubNGi5ETqAVSqD9N4P+LfH
	alaEGWDFDFI1wcMxEmkdXDLA52WkQWQqtQZ7gZYZtj0TxGrfmbRyGSfD/i62fZN8vc8v0U2jcsP
	ULf6UtXa591uplFqAI79Fcj2ZvritxF+wjjx+cZITSpA9zz6Ffp4pvJxgjRM1RSk+KqD1cEtD0W
	gj81Ck0e61bvokt5pySnQxVtzn8/ojp2p1Mz8tLCZ8MnjSSx8agB0h++1Cx/vsfD8PBmH6acBID
	18ltMWsh5pfqxAv7lq5mdgl+AE1eDCSACM0G2R8eIF/kMEwBYNu3U1a117WxfORvQScmrNHO7sa
	wqfugkO+jKEqn1LE9K9Ws1fE5RrM8IqIiHVf8ErpIU2DBYBeNFDKyqJAariDT19hGAi3ebEmYx4
	pxq7vVS54yu4sys1yQIqyd1VvPngrpyK6AgNZuP0rc8w9ZwEBOc7FMLqH8tOWyg7BoVqo9posTG
	b6vrLx0TorLzV90bueU/83v9VpWqiXNo76ze8AOPmBMYJN7qrUxqU5myoTMUNKS729eLt
X-Received: by 2002:a05:620a:28d4:b0:953:d461:f2bd with SMTP id af79cd13be357-955a15b8954mr4429252185a.9.1798602310229;
        Tue, 29 Dec 2026 19:45:10 -0800 (PST)
Received: from dmitrys-MacBook-Pro-14-inch-M5-Max.tail0de09.ts.net ([2600:4041:423c:2700:ec8a:62cf:618f:c351])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dffe2adasm2473802385a.35.2026.12.29.19.45.09
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 19:45:09 -0800 (PST)
From: Dmitry Spikhalsky <dmitry@chalk.ai>
To: Sean Christopherson <seanjc@google.com>
Cc: Adrian Hunter <adrian.hunter@intel.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vishal Annapurve <vannapurve@google.com>,
	Xiaoyao Li <xiaoyao.li@intel.com>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Nikolay Borisov <nik.borisov@suse.com>,
	Yan Y Zhao <yan.y.zhao@intel.com>,
	Kai Huang <kai.huang@intel.com>,
	Binbin Wu <binbin.wu@linux.intel.com>,
	Chao Gao <chao.gao@intel.com>
Subject: Re: [PATCH 5/5] KVM: TDX: Add sub-ioctl KVM_TDX_TERMINATE_VM
Date: Tue, 29 Dec 2026 22:44:11 -0500
Message-ID: <20261230034411.54529-1-dmitry@chalk.ai>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <aIzu4q_7yBmCIOWK@google.com>
References: <20250729193341.621487-1-seanjc@google.com> <20250729193341.621487-6-seanjc@google.com> <b27f807e-b04f-487d-be13-74a8b0a61b42@intel.com> <aIzu4q_7yBmCIOWK@google.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Fri, Aug 01, 2025, Sean Christopherson wrote:
> So I'm leaning toward keeping "KVM: Reject ioctls only if the VM is bugged, not
> simply marked dead" (with a different shortlog+changelog), but keeping vm_dead
> (and not introducing kvm_tdx.vm_terminated).
>
> Thoughts?

Is this still the plan? Adrian and Chao were both fine with it, and
patch 1 has since landed as commit 8cd280282d12 ("KVM: Never clear
KVM_REQ_VM_DEAD from a vCPU's requests"), but I couldn't find a newer
version of the KVM_TDX_TERMINATE_VM patch.

We're evaluating TDX for GPU-backed confidential VMs, and slow teardown
is a real problem for us. Two shutdowns with QEMU 10.2.1 on a 7.0-based
distro kernel:

  VM memory (cgroup peak)    time to stop
  613 GiB                    22m06s
  687 GiB                    24m20s

The replacement VM needs the same GPUs, so it has to wait until the old
QEMU process has exited. The use case is simple: the old VM is destroyed
and the new one gets fresh guest_memfds. The VMM only needs to be able
to finish its cleanup after terminating the VM.

If you have a branch, or plan to respin this, I can test it on the same
host and report teardown times with and without the ioctl.

Thanks,
Dmitry
