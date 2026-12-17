Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515442;
	b=RWRskKr1U9pBuxPRejQsR140qxoLfLnbpMCqVoN79T68LjiUb+Nl463ARIGG8guFLdmO
	 J4WQp0PPlfk7gf/dWOJir9sYAVKlD22Y8t621EPFdl186jFmH6bS08YscKO+V1rgtvNF5
	 G4bVcLXpTg/D5xBeubd89hODMymOUxDklkbk2gCnnVBnXNHt6oaQ5udCo2fK3ISqIDbWT
	 hhqIeZWxdXzmFhyuRUeaaVrTIYXqjcd6iymlmYS+nZZUa5lzd4zqKfYKLs1BdZiDQ1q+3
	 QX4ytXOm+dCsRLBTr/goTsnDr3sQotWnpboJOYcyZ+NcCtRCuxl4b6aGp1k9fOpBsuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515442;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=RfzgpBnWRTTdGDX4zTXgHZS3KxhGwmPX/Q4qWtX6evs=;
	b=d2OEP8LBJ3quRj0wI4dT4XDxL08C5cbhxax3oSJuT0hDEmJD7KcF/BiZEVl5y2SZ5MVa
	 nWi53stJmFZ1a0YpO/Vtz7L+LSbnMClcstssSEu9pGH5TFDVuZjUKH8RjoChRR7hwjVZP
	 rH1aYruHvv9u1cTFTuFKk60LsmRXY+dWRaFdIEiLg+Z4YBQXeVsfqxOI/dmMVB1qlz1+v
	 sFXHeNxp0LagUGjW2zppmAedxidzC/pGqGqElkf1M4oN9bONLt7Vzh4gDmdeXNSqQa8wl
	 FgAsTihkOuKqdTlvCBJKChPF5SyFzS+l0XRo89c4VsvveY0EUJeo1mvLNOQdzf6c3ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nhPFQVk0;
	arc=none smtp.remote-ip=209.85.214.200
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33EEA606A323
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 13:50:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33EEA606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nhPFQVk0
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0329e57eeso7919335ad.3
        for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 05:50:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797515441; x=1798120241; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RfzgpBnWRTTdGDX4zTXgHZS3KxhGwmPX/Q4qWtX6evs=;
        b=nhPFQVk0wCJBPNHUbKkV8DIkUSnsfbEFqOcgyVXSAlQqJmDYfVRwaCrPStLA/tezOe
         gE0Xu2AR78OnMIBweGB+oRd+bYtacL8ZtzUVmD2VfRp34sKUzJYyk2qx2BoKmP8SZ8bN
         kEGIU7S7wPbBcVc2mIW4hf0tYAEShTyZ64YcqyMwd4NARQQ9dGkn6X2KBorACwFjCWXM
         uwEdQzTULPAlvhSfET1qyb3uFI4Z/T7Jep7OnquuowVHsQBcIg4raSF9k4sipvN0UXZE
         loBoRssOqVHj/iUHzp7v9Qy6TtxATF22BCOazISR6sykaWXooT+iUbTPXNdV9bEryzwA
         yErQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797515441; x=1798120241;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RfzgpBnWRTTdGDX4zTXgHZS3KxhGwmPX/Q4qWtX6evs=;
        b=wf1367nu/4NgCZUf3En8LQ4GI8EJMtq8cFJJgakZtuVBrpglpcUr3PZc5dVJIDsWpX
         MYpW2hvIwMWfQod+fQde9v7bDpupKWPPVRcwkL2+h0JVye9KwfAxxzULX1dnplMg4XTH
         LzJLGUMlYK/C6IrAqZ4zGvXQ107wegydGYVbxth1L6vdTirPiz+RZj8LfyUMcNn/20Nz
         ViopNmlJIWVD5Ei+rZilDbZSIkon1jsnzWZ+VCZImo6cL+1vxgL/NIVtd8G3kvfQOEQx
         U9w88j+S6b1eugDbEbwn/q+RCh2BAqUXrwSAm0OMonaqyZQN8c5fTJOHWMhSelyiypsZ
         aM/Q==
X-Forwarded-Encrypted: i=1; AL+hErHTPrBraUtSwMZSBxqkG4LEgsOwP/Y4uaCQFW7+NOFrdFUMMeYbEOAHMlEOzUwtzAKMZCE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFu8ic8BwcJVGlZzJn4l/036aLpnjdwH2i6gh0dVE1kXDlyVFJY
	9ccZ9ebg7vT8LZa96niEBXxEsbTNLMZMn6eIMdU5TJdRtmWPFR7OoHdCj8BGs8TRd4jRrRy1kYC
	7FcLaNw==
X-Received: from plkk15.prod.google.com ([2002:a17:902:c40f:b0:2f0:447c:4e71])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:41c8:b0:2e4:adb3:c776
 with SMTP id d9443c01a7336-2f548a2ed5fmr20286375ad.24.1797515441181; Thu, 17
 Dec 2026 05:50:41 -0800 (PST)
Date: Thu, 17 Dec 2026 05:50:40 -0800
In-Reply-To: <010001a283b287df-b04c5967-53ba-4686-bcdd-3527f03a8ff0-000000@email.amazonses.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217-kvm-msr-filter-fastpath-v1-0-0b71a18a249b@ahmedabdelfattah.dev>
 <20261217-kvm-msr-filter-fastpath-v1-1-0b71a18a249b@ahmedabdelfattah.dev>
 <sashiko-outbox-275085@kernel.org> <010001a283b287df-b04c5967-53ba-4686-bcdd-3527f03a8ff0-000000@email.amazonses.com>
Message-ID: <ayPosHeWqK0erOzy@seanjc-mac.roam.internal>
Subject: Re: [PATCH 1/2] KVM: x86: Apply the userspace MSR filter in the WRMSR fastpath
From: Sean Christopherson <seanjc@google.com>
To: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
Cc: sashiko-reviews@lists.linux.dev, kvm@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"

On Thu, Dec 17, 2026, Ahmed Abdelfattah wrote:
> On Thu, Dec 17, 2026 at 10:53:05AM +0000, sashiko-bot@kernel.org wrote:
> > In addition, every non-fastpath, non-x2APIC WRMSR exit hits the default
> > case and returns EXIT_FASTPATH_NONE, where kvm_emulate_msr_write() calls
> > kvm_msr_allowed() a second time.
> 
> Right, that second lookup is pointless.  x2APIC MSRs bypass the filter
> anyway, so the check only matters for MSR_IA32_TSC_DEADLINE.  I'll move
> it into that case in v2.
> 
> > Moving the check into the MSR_IA32_TSC_DEADLINE case avoids the duplicate
> > lookup on non-fastpath exits, and caching whether writes to that MSR are
> > allowed in kvm_vm_ioctl_set_msr_filter() (which already synchronizes SRCU
> > and kicks vCPUs) would keep SRCU out of the fastpath altogether.
> 
> I'd rather not add cached filter state for this.  What's left is one
> SRCU read-side section per TSC deadline write handled in the fastpath,
> which is small next to the VM-Exit itself, and every WRMSR that goes
> through the full path already pays the same.  Happy to do it if the
> maintainers prefer, though.
> 
> I'll wait a few days for other comments before sending v2.

I think I'd prefer to retroactively disallow intercepting MSR_IA32_TSC_DEADLINE
when TSC_DEADLINE is advertise to the guest and the local APIC is in-kernel.
I don't even know if I'd bother with a code change, just update the docs.
