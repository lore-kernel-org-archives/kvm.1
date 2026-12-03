Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315861;
	b=UTM7FUbhIvNnWLSH6iyCBdwrYzfzRiBZiYBxn2mRD78HCwX8f6hMbtjBdMRPEqnr/yef
	 b34KMIUIhPwcHnWsg7HRw9+fOCC8uY1b63Tu2xHelv3eR7tolNJWlSpuXF9UuqY9MDL04
	 QrRMOgEShhkWvV77w8N0f8j9nCOsaMxsttob2LNx1y4Ai2z8zfNCvAt/7BtcEY7q4uvpq
	 C1mumffM5kr9qrZfmdNO8pc7rShUdpN6UaNj2fOC/t6OsQCgG8Z7Ym8AgleEEaiqwG8cx
	 QSPPfb5c1ya7R7aXe5C/vbUusKbmeKoXbFqQ96gm/Zf5pfx/Gr0vid8GXuFUqiOIAGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315861;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding;
	bh=5qjGT4wYeGche18iTXCbojK8CIDdVD2CswELzdJd3SM=;
	b=DsOgRDuFDZniXNVr5QR4xPRVS/aVdsk1IDQYkapBnU4mJXBISbcQD0UlzrS2fwgycRaN
	 HBzjq+V7MSlPJhOW2OeA7jdwxDyWCnA23I7PgKV7oVcDZIEtmZJ+DrZNEmR5L+o3yD6f3
	 LW2CIeyZfT5JR+e9GlOrMqe4BdGXzjXBaSlS645093F85ntEGvdIifNm55CkDaG/yoWLC
	 h4NSqPHtDZDQdIkCO5CkOEAeD1cty0wunUz8BJ5MrETivKa6a20ZPYDx7LshyQD4YFt9w
	 C4bPPOyHJwNWko7LJPXeSezc9A8eUYN3FqjRg8QEpZxSX4p93C3y9+foXXBeza0ybRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=pldr5yrn;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B42E8606A339;
	Thu,  3 Dec 2026 16:37:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B42E8606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=pldr5yrn
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 105311477;
	Thu,  3 Dec 2026 08:37:37 -0800 (PST)
Received: from LeoBrasDK.cambridge.arm.com (LeoBrasDK.cambridge.arm.com [10.2.212.21])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 932C33F86F;
	Thu,  3 Dec 2026 08:37:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796315859; bh=fjMZxdBKTKIlWfebuzBZd6/7ETRpBzTToItSC8CPYH4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=pldr5yrnWYuFQX4SWEynIu+QdmF1axfDqHbt2GfE8F1vfBQ6TVeGFZOh1N30x2gK6
	 sGhOqgs18+riyTxqX1O1ah3kigkFDa+DaY1XrWErYDv1PzvT1JoU55FA9N3rkUOFNk
	 U3B38sJ54L9h6sAP3enzrTCG7guJ/D7+voz8A+4w=
From: Leonardo Bras <leo.bras@arm.com>
To: Tian Zheng <zhengtian10@huawei.com>
Cc: Leonardo Bras <leo.bras@arm.com>,
	maz@kernel.org,
	oupton@kernel.org,
	catalin.marinas@arm.com,
	will@kernel.org,
	corbet@lwn.net,
	pbonzini@redhat.com,
	yuzenghui@huawei.com,
	wangzhou1@hisilicon.com,
	yangjinqian1@huawei.com,
	caijian11@h-partners.com,
	liuyonglong@huawei.com,
	tangchengchang@huawei.com,
	yezhenyu2@huawei.com,
	yubihong@huawei.com,
	linuxarm@huawei.com,
	joey.gouly@arm.com,
	kvmarm@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	seiden@linux.ibm.com,
	suzuki.poulose@arm.com,
	fuad.tabba@linux.dev,
	mark.rutland@arm.com,
	seanjc@google.com,
	rdunlap@infradead.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	skhan@linuxfoundation.org
Subject: Re: [PATCH v5 13/15] KVM: arm64: Add HDBSS buffer size ioctl for dirty-bitmap mode
Date: Thu,  3 Dec 2026 16:37:31 +0000
Message-ID: <axGay9W103SJXo7S@LeoBrasDK>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <0a0952f9-30b3-4799-b3fc-fb871a7f40d8@huawei.com>
References: <20260929103655.85107-1-zhengtian10@huawei.com> <20260929103655.85107-14-zhengtian10@huawei.com> <auioRICO9Frhk-zT@LeoBrasDK> <5a096cca-713a-4449-83dc-c763dc06c085@huawei.com> <au30PSHX_UBIIx_Y@LeoBrasDK> <0a0952f9-30b3-4799-b3fc-fb871a7f40d8@huawei.com>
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
Content-Transfer-Encoding: 8bit

On Thu, Dec 03, 2026 at 12:56:57PM +0800, Tian Zheng wrote:
> 
> 
> On 11/6/2026 11:37 PM, Leonardo Bras wrote:
> > On Fri, Nov 06, 2026 at 06:27:27PM +0800, Tian Zheng wrote:
> > > 
> > > 
> > > On 11/2/2026 11:12 PM, Leonardo Bras wrote:
> > > > On Tue, Sep 29, 2026 at 06:36:53PM +0800, Tian Zheng wrote:
> > > > > In dirty-bitmap mode, a larger HDBSS buffer lets the guest dirty more
> > > > > pages between VM exits, at the cost of memory. The default of one page
> > > > > per vCPU is a reasonable starting point, so allow userspace to opt
> > > > > into a larger buffer via KVM_CAP_ARM_HDBSS_BUFFER_SIZE.
> > > > > 
> > > > > The size is specified in bytes through KVM_ENABLE_CAP and must be a
> > > > > power of two in [PAGE_SIZE, SZ_2M]: the upper bound is the largest
> > > > > HDBSSBR_EL2.SZ encoding, and the power-of-two requirement matches the
> > > > > buddy allocator. It must be set before any vCPU is created: -EINVAL
> > > > > after vCPUs exist, -EBUSY if already set.
> > > > > 
> > > > > The capability is rejected in dirty-ring mode, where the size is
> > > > > pinned by kvm_arch_dirty_ring_size_updated().
> > > > > 
> > > > > KVM_CHECK_EXTENSION returns the configured size for a VM, or SZ_2M
> > > > > when queried globally with a NULL kvm.
> > > > > 
> > > > > Signed-off-by: Tian Zheng <zhengtian10@huawei.com>
> > > > > ---
> > > > >    arch/arm64/kvm/arm.c     | 34 ++++++++++++++++++++++++++++++++++
> > > > >    include/uapi/linux/kvm.h |  1 +
> > > > >    2 files changed, 35 insertions(+)
> > > > > 
> > > > > diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
> > > > > index 5a7046acb62e..eadbf3a88d31 100644
> > > > > --- a/arch/arm64/kvm/arm.c
> > > > > +++ b/arch/arm64/kvm/arm.c
> > > > > @@ -19,6 +19,7 @@
> > > > >    #include <linux/kvm.h>
> > > > >    #include <linux/kvm_irqfd.h>
> > > > >    #include <linux/irqbypass.h>
> > > > > +#include <linux/log2.h>
> > > > >    #include <linux/sched/stat.h>
> > > > >    #include <linux/psci.h>
> > > > >    #include <trace/events/kvm.h>
> > > > > @@ -203,6 +204,31 @@ int kvm_vm_ioctl_enable_cap(struct kvm *kvm,
> > > > >    		r = 0;
> > > > >    		set_bit(KVM_ARCH_FLAG_EXIT_SEA, &kvm->arch.flags);
> > > > >    		break;
> > > > > +	case KVM_CAP_ARM_HDBSS_BUFFER_SIZE: {
> > > > > +		u64 size = cap->args[0];
> > > > > +
> > > > > +		if (!system_supports_hdbss())
> > > > > +			break;
> > > > > +		if (kvm->dirty_ring_size)
> > > > > +			break;
> > > > > +		if (size < KVM_ARM_HDBSS_DEFAULT_SIZE ||
> > > > > +		    size > KVM_ARM_HDBSS_MAX_SIZE)
> > > > > +			break;
> > > > > +		if (!is_power_of_2(size))
> > > > > +			break;
> > > > > +
> > > > > +		mutex_lock(&kvm->lock);
> > > > > +		if (kvm->created_vcpus) {
> > > > > +			r = -EINVAL;
> > > > > +		} else if (kvm->arch.hdbss_buffer_size) {
> > > > > +			r = -EBUSY;
> > > > > +		} else {
> > > > > +			kvm->arch.hdbss_buffer_size = size;
> > > > > +			r = 0;
> > > > > +		}
> > > > > +		mutex_unlock(&kvm->lock);
> > > > > +		break;
> > > > > +	}
> > > > >    	default:
> > > > >    		break;
> > > > >    	}
> > > > > @@ -500,6 +526,14 @@ int kvm_vm_ioctl_check_extension(struct kvm *kvm, long ext)
> > > > >    		else
> > > > >    			r = KVM_ARM_EAGER_SPLIT_CHUNK_SIZE_DEFAULT;
> > > > >    		break;
> > > > > +	case KVM_CAP_ARM_HDBSS_BUFFER_SIZE:
> > > > > +		if (!system_supports_hdbss())
> > > > > +			r = 0;
> > > > > +		else if (kvm)
> > > > > +			r = kvm->arch.hdbss_buffer_size ?: KVM_ARM_HDBSS_DEFAULT_SIZE;
> > > > 
> > > > This whole thing of allowing hdbss_buf_size to be set only once makes
> > > > everything more complex. Why do we have this limitation again?
> > > > 
> 
> Hi Leo,
> 
> I'll drop the -EBUSY gate on hdbss_buffer_size:
> 
> ```
> +		} else if (kvm->arch.hdbss_buffer_size) {
> +			r = -EBUSY;
> ```
> 
> On the ioctl design itself, I have two points: one on freeing the buffers,
> one on when the size can change.
> 
> **when to free the buffers:**
> 
> I will free at vCPU destroy only, which means the buffers live from the
> first enable until the vCPU is destroyed.

If that's the case, changing buffer size should return error after the 
buffer is allocated, if the set value != from current.

> 
> The alternative is freeing at disable, but the RELOAD request we send
> when disabling only guarantees that every vCPU has left the guest; the
> flush runs after the request IPI is acknowledged, so freeing right after
> the request returns would race an in-flight drain.

Wait.. reading your current patchset: when you receive the request, you 
leave the guest and drain the HDBSS buffer. Then you reload stage2 to get 
the updated VTCR_EL2. I don't see the in-flight drain happening here.

Could you please ellaborate?

> Moving the drain
> ahead of the request-ack point would mean draining with interrupts
> disabled, which is milliseconds on a full buffer. So vCPU destroy is the
> simplest correct point.
> 
> > > > I mean, if we want to restrict size changes after the first hdbss buffer
> > > > gets allocated, it makes sense, other than that, I would like to understand
> > > > the reason for that.
> > > > 
> 
> Based on the above freeing design, the second point is about when userspace
> is allowed to use this ioctl to configure the size.
> 
> We adopt lazy allocation to save memory, which means the buffers are
> allocated at the first dirty-logging enable and freed only at vCPU
> destroy, so a VM that never migrates never allocates them. Given that,
> the remaining question is **when the size can be changed** (there are three
> methods):
> 
> - Allow changes only before the first vCPU is created. The size is a setup
> parameter: no extra state, no races.
> 
> - Allow changes any time before the first HDBSS enable. This needs a flag
> recording that the first enable happened, and the ioctl has to take the
> memslot lock to serialize against a concurrent enable.

If you always allocate the buffers for every vcpu at once, you can only 
check if one of the vcpus has a non-NULL buffer. No need to have a 
'enabled' flag.

> 
> - Allow changes any time HDBSS is off, even after an enable. This means
> freeing the old buffers from the ioctl: serialize against concurrent
> enables, drain in-flight exit-path drains, then free and let the next enable
> allocate at the new size.

If we opt to free buffers when we disable dirty-tracking, we could only 
check if there is a buffer already, and then deny in this case.

> 
> I think the first two are reasonable. I'd also like to hear your opinion on
> this, and I'd really appreciate a reply whenever you get a chance.
> 

I still did not get what is preventing us to free the buffer in dirty-track 
disable. It should all be already flushed by the time we RELOAD_STAGE2.

(If the race is about actually freeing the buffer (not draining), we could 
do that in the RELOAD_STAGE2, but I don't think it's needed.)

Thanks!
Leo
