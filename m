Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796793963;
	b=NQsnGVLIdFT1j88Vx7tNhE5RpFdMeU0rpWxMMlH+Bl7KyjrRJhgfZa2nQyq47sZxN/5k
	 yV0em4+ZqmTmrY3vwKKRx2VRTFeRF9nIpU7g87h82eWGwlkJG1hNgvrJCaGe5rFpDlLGb
	 cb29Zp29+VY9ubwdnX7jYAnElwBD47b9NrVgHBGv3LU2dxgOhgU+BxuDXMCnRfeghmmgd
	 zx75s5V1C+xmr3P8983lWwEYafTE+U6gDCYruqExJqKADzlr34Y/rnSu9K1M54ndzIrwl
	 dUsJsx+DWwabRhAmNedEzFnkw4asQ4iEXfLMhFfkdbV5TZhDClMC/+l/2DeLlBUFzgQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793963;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=rGOa5DGziBuxczFFOHlfOao25hGGmVHg+bMCEsYKvNs=;
	b=M50q+0Rj1xyfng4ALpZNxncHeM6Dk9o7aiAr6BGnACSndF/NSHUsvFqWwKUyD/+A6HEo
	 RftLCFJgz9x7weRJAc8TRbkE7c6mRHQt3kaFeVu+sq8TIcbM6WevI2obBw6T6RinQvw2y
	 J30NBQ9z0LXHrg1cHv4d/IdFwzG+QrysM37TqfuJhj0o+eXYX+SXQrtQkMsAbLPl/8ewO
	 sGTXjpug39yZhHhm7239ZnIT3ux/nTyW54cOdDCj/RQ76Jx4+vH/n3q8wS2q2bqGypfT5
	 rDut0HSlGFAeSZzNlxFgIsmzVH6DtPdTSF8plenJGNdbKTcE5k+uzeD8jiMyx6Dv/CQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xpQsBZbz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.49
Received: from mail-oa1-f49.google.com (mail-oa1-f49.google.com [209.85.160.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E122F606A320
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 05:26:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E122F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xpQsBZbz
Received: by mail-oa1-f49.google.com with SMTP id 586e51a60fabf-48e94879f02so118288fac.0
        for <kvm@vger.kernel.org>; Tue, 08 Dec 2026 21:26:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796793962; cv=none;
        d=google.com; s=arc-20260327;
        b=VPO6TLxF69MfNGalc6/K5KVkKpX7VkWJLf+ldgz0hY93IJjg0ovabsM6abXqsmLmQn
         IX3gfqBUAoepa/m4mkXVwotB1RbXfcX8EqlmcGzS871Ow3U7tI9ELGcu3ioidbRX9P/T
         8Ua37FKXbR0oRkMumIuCDTnrGAm62T9U4tV6UhOiojfdVnMVuDv/wuswnoM3gT9e35D9
         B8b0BNGyt6KZH/V4h547tdRiK0OmqMW/6BtkWRwlkCvOrEjVAPC/13VhvwkNn6TdYJX1
         If4L3mFcK/fLFbzJifdqKeK+EpQ2nCJGel0aoabySWdmjBDldGSUcGj0oJD1NA/J4kCU
         oqaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=rGOa5DGziBuxczFFOHlfOao25hGGmVHg+bMCEsYKvNs=;
        fh=PZIE5OMnM3Ri4cVnwYCfMtsfDqqdnV0Sw8k2slVEwYY=;
        b=I10Ik9ieo0bxtwU6k1ci8pxPZGymqh+VEK0Trs5WH88e3CizgYPoZ65pjj2hsU0a5z
         DkuUACi1uEiyMEC9WL71zpgudeRYTcqA6utHH973aFL3rA/5K20kW9DtOsibwJIx4xcl
         cJ0oZ2QmTkvcFmBuWVw/YjyarzIj+5BaWCqe/HNXPswsfDtfRInYtRqij8WJ+pwdaJLP
         nqTPnh4P09ibMj4gF3N5AcviqU9FtCluWOUJ5XqCNl6mcD1KGqFmZRrJokVdNoH+1uQd
         HpUgwWAZ9xwIcjb7H06z7Ls66FbhaLGcBRzlD3lTAmw+rF7Ze2afgqUxOzywjbwTVyOM
         ha1Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796793962; x=1797398762; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rGOa5DGziBuxczFFOHlfOao25hGGmVHg+bMCEsYKvNs=;
        b=xpQsBZbzi3q5dkreoJEBTBxkl9b0Sgr5iNstdOvNfbyxfAg7xToXFpjaQaFdistSOu
         rttRvpGnQFxJBgwhpaZ1qcFBBSWVKtAvEnLk8LyY6J5smfPMOii7aWD0wwLIkSkkCTFW
         RP11rWGGBJvu/54enbFPa4gxN3Ujaggc7+IrVBgHXbfA+JroMOGMFB+ZGqOKJvdGU6GO
         ZjOXSRYpg6VCl++SU5aJ4CO4WxXDkcRdWOBgamlVlaXA73mSANCIJReWZuJeXVidb0j8
         fT+Salgv97/0kUdAoMO9kSPjvzteDwYcfdlb2berllHJkx1p1y4ZMGCxIBSRevEo/cdA
         6Kfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796793962; x=1797398762;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rGOa5DGziBuxczFFOHlfOao25hGGmVHg+bMCEsYKvNs=;
        b=od+Tho58pXqym3/fcDv3FbygKOinREbCfp+sCx6MHABYN9G5W1AXW7VDouXQ4QqQCj
         onhg0myonn/1mOgRg0WtesprOJ/2M2s94UUsGc7xqI0IWYNVLPZUIBosEqeIFMcbqoyC
         SmOk4P8rs0BsIu7hUx/2Ywef3pcTYBGhhUhx/rYK7PhAHm9IfI3VwF+cpIV0d9P7gTSP
         gcbOAClWzkBHljQtJEzOmjOaYOTgcrMEN36VEaw1yL685PUiS5608llw9Y+8kgkwKrso
         HjCDtOFYKECWKy4dvAzAijIJ/7wkoO3zy85bmjE0XJ6lpx49gBttQvqG0xB8eLdfZrWc
         exOw==
X-Forwarded-Encrypted: i=1; AL+hErGC4klCBMmZAFb1LGW69sejZie1njZVfDOGV+5KBg7T0YJsz6t9YBr+SBVQoxWoRVK3yhQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/5h+DKzu4s5xxyjBoHQR7tEMZZw1wixdClScQRUVWD4i9tr2E9
	3g0SVKvOGwZbJ2JCb3Hd0uDEZKZZf6dvKLeeMPgBtxh19zTSfKNISwB0Hos6c0Y3PNVixykjKdz
	kLg44Hfzo1WgiZyiV3vUsdIoA5u/Qvqw=
X-Gm-Gg: AZFdTZfzZcpHKA2TNlNSyawtJPvdOYeGVxrds/1DPUJbIu16H4mVm9HMsRZTp6YfXZi
	BjLMekaynGxSlCvQ2l4HBSXwy7iB2WvWiWYCSTd6OKboUpxqrHE0sSO2dUuVfFu0WqkS3R1u+Me
	HvmCPvnWZW1gF/BBkkHpg3eaiQNg0AdmMqoZLUBudqbH3buKfmoSSasYggeg+nokMuTIY8WsvKG
	mZOfFFV3reFIn8pqPbPFr4AtZKZ15AhEAXsqSv7K3/TsoChf8y0CkKAfSrKU8pOpQMovP9dsc8a
	GAMbXld33dYt2W212dN3x+7E+/FeRMeJmOnZpAGAbM7eoLdZDjX/L3VDDXaVRn17mGvdDg7Sd30
	gXppnHtxL8ZGX2ELlSKh983OCqC7hMc2+tRK3pisciK8nO+/GZf2lCm8YS8bCDD499dzhNw==
X-Received: by 2002:a05:6808:150e:b0:568:39f2:1254 with SMTP id
 5614622812f47-57f93f4c8e9mr1178805b6e.47.1796793961328; Tue, 08 Dec 2026
 21:26:01 -0800 (PST)
Received: from 320894214040 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 8 Dec 2026 21:26:00 -0800
From: Brian Cosgrove <cosgroveb@gmail.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 8 Dec 2026 21:26:00 -0800
X-Gm-Features: Aa3M54rAyrvM1uYTQmEw7tuT0qjTT5XZdOOO0LtVyaG-73bsK1lIvmDoB7ci1fA
Message-ID: <CAGKCzNDsB-2nKWvxW_HrvVQZed_BFom58irZPAc6RjpVNeJkug@mail.gmail.com>
Subject: x86/kvmclock: Task CPU time stalls after hibernation when QEMU restarts
To: Paolo Bonzini <pbonzini@redhat.com>, kvm@vger.kernel.org
Cc: Vitaly Kuznetsov <vkuznets@redhat.com>, Sean Christopherson <seanjc@google.com>, 
	David Woodhouse <dwmw2@infradead.org>, x86@kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

After my x86-64 KVM guest resumes from hibernation in a new QEMU
process, a busy loop measures 3.000 s on CLOCK_MONOTONIC and 0.000 s
of process and thread CPU time. Resuming in the original QEMU process
or booting with no-kvmclock gives the loop 2.996 s of process CPU time.

I first saw this on Debian EC2 when GnuPG decryption timed out at 180 s.
My test guest ran mainline a881f0a88e12 (7.4-rc6) under QEMU 10.0.13
with one vCPU (-cpu host, Ryzen 7 5800X). Run the loop, wait 20 seconds,
then hibernate with "echo disk > /sys/power/state". When QEMU exits,
restart it with the same kernel, initramfs, and swap disk
(resume=/dev/sda). Run the loop again.

With PVCLOCK_TSC_STABLE_BIT set, kvm_sched_clock_read() fell from
23.725 s before poweroff to 0.761 s after restore in a diagnostic build.
The guest kept its boot-time kvm_sched_clock_offset. Saving the scheduler
clock before hibernation and recalculating the offset after
kvm_register_clock() gave the loop 2.996 s of process CPU time.

Does that offset adjustment belong in kvm_restore_sched_clock_state()?

Thanks,
Brian
