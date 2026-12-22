Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797921118;
	b=xWmxqdtryA1YUCIDWuwY3Y25rq+8rGvIqhQ2XdkL0WGJO+i4Yu4g15T3lqDdzLgKNgV+
	 /NNiHHzb9x8VpZwvJlNoQhvdWnPihFUl+h4VtK2/jPXLia9UTs7uoJGfnwLi37nO8fVUW
	 UYk0SVXzRanDJOMqVlup3HwXdZPSxn/VTstIE7trjf7ErOT+XxySlDE/BoEFf4iLugvVF
	 vZCSLrh6qzMZz7TJz71eJsr/ZOV7lniV88uWJsq8y5DM+iDqW9bB+MiiKocgc8e+uVBYc
	 /T8KngvYKgChRpoJ9aw6Km/36pwt/eMXQv1QHzr/V+wa/fvg+dflKrKOECiuIKIvgGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797921118;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ioUvqaPBhvsaCjrpW96ierVa7V9nTtkrqMM5cLcXwk4=;
	b=foEFIhHxu5ns1rEe8yN1b01QX6Kp9k3JpN328x79LB9IXXJVXMue+xVQXW12GvdBh5ge
	 wvbTlyewN/ljtcBFwKHPRGUJ4H8d0OCgA4/PguaaTv/CmOk7zY711yv235DnAfCLZqG/L
	 Id2hMDKhM0rgBfAQWwMMpl6aWj29LbC6uBq9qSHnPkU4Y4Ofl7K6hpuhvNL0kvybscb/N
	 sK519H2IW1yr9qlcx4LDSFe6FsvHOBNedyk2I766KsrZb4Jn+3SbzNw2wK8CDspIkEW7D
	 nmisHgvEnxb6orL4pEdsMnvoPuh4gWBdRkUwe4kIr4wmBTlEQEV6ITOzPwiFmYoXPWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BKiTg4Sn;
	arc=none smtp.remote-ip=95.215.58.95
Received: from mta1.migadu.com (out-95.mta1.migadu.com [95.215.58.95])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEBBE606A333
	for <kvm@vger.kernel.org>; Tue, 22 Dec 2026 06:31:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEBBE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BKiTg4Sn
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=5gfds9N+Qc1JlSa/1Y5dtHCvaUqLiVsyhfeO2u98NRg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797921115; v=1; x=1798525915;
 b=BKiTg4SniP+LuwomamiCZjMjmeV6xowq865wFLraLGJrUquzPAHy2Df7feCyu+hkbLV14C69
 QV2updKebcdp2U54tAL59NAFMNDD1T1J1hD33Of2Ar6yTD+YHn7ckTyADHWXepa1OGHT6xddc6N
 WOQ/Rj0QvS0qsfcDbI8Iqzk4=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c6f08272428c551e;
	Tue, 22 Dec 2026 06:31:55 +0000
X-Mizu-Trace-ID: c6f08272428c551e
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
To: Josef Bacik <josef@bacik.io>,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Cc: Qiliang Yuan <qiliang.yuan@linux.dev>,
	David Woodhouse <dwmw2@infradead.org>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] KVM: x86: Keep the master clock off if the host is a VM on kvm-clock
Date: Tue, 22 Dec 2026 01:31:49 -0500
Message-ID: <20261222063150.2472293-1-qiliang.yuan@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217-b4-kvm-clock-host-v1-1-ea1d2b74fc17@bacik.io>
References: <20261217-b4-kvm-clock-host-v1-1-ea1d2b74fc17@bacik.io>
Content-Type: text/plain; charset="us-ascii"
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Thu, 17 Dec 2026 15:45:44 +0000, Josef Bacik wrote:
> In a nested virtualization setup, if the outer VM (L1) runs on kvm-clock,
> keep the master clock off.  Otherwise its KVM can get into a loop that
> interrupts all vCPUs of all inner VMs (L2) at every timer tick.  That makes
> the inner VMs slower, no matter which clock they use themselves.

It is worse than a slowdown: the same bug can also hang L2.  I hit that on
v7.4 on AMD, with a 1-vCPU L2 and an L1 that runs on kvm-clock and has its
TSC marked unstable.

With an unstable TSC, kvm_arch_vcpu_load() sets the L2 TSC back to
last_guest_tsc and relies on KVM_REQ_CLOCK_UPDATE to catch it up.  It
doesn't make that request on a normal load if use_master_clock is set.  So
the L2 TSC stands still across HLT.  The timer interrupt arrives, but L2
sees that its deadline hasn't passed, arms nearly the same deadline and
halts again, over and over.

[...]
> That update uses the first check, so the master clock stays on, and the
> next tick does the same again.

That loop is also what hides the hang, because each update makes a
KVM_REQ_CLOCK_UPDATE.  But the loop can stop, since
pvclock_gtod_update_fn() makes the requests before it clears the flag:

  pvclock_gtod_update_fn()              vCPU
  ------------------------              ----
  request KVM_REQ_MASTERCLOCK_UPDATE
                                        pvclock_update_vm_gtod_copy()
                                          use_master_clock = true
                                          kvm_guest_has_master_clock = 1
  kvm_guest_has_master_clock = 0

After that, pvclock_gtod_notify() sees 0 and doesn't queue the work again,
while the master clock is still on.  In all four hangs that I traced, the
last update had this order.

[...]
> Make the first check reject kvm-clock again, like before that commit,
> because kvm-clock doesn't guarantee that the TSC is stable.

This fixes the hang here too.  L1 ran v7.4 with KCSAN, which makes the race
much easier to hit, and L2 alternated between 20 ms of work and 20 ms of
sleep:

  L1 kernel            L2 hangs   run length
  v7.4                 8 of 8     hung within 15 s
  v7.4 + this patch    0 of 4     35 s

With the patch, the master clock stayed off in all four runs.  I haven't
seen the hang without KCSAN, but I only tried three 90 s runs.

> Fixes: ef7d809987c9 ("KVM: x86: Use kernel timekeeping snapshots for getting kvmclock time since boot")

Since that commit is in v7.4 and L2 can hang, could you mention the hang in
the changelog and add this?

  Cc: stable@vger.kernel.org # 7.4

Thanks,
Qiliang
