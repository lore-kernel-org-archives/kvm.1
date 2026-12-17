Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.167.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797538247;
	b=Vku4YvcWKAABv13wwUBr6cklXxNlLs/rxn8PYRoKbXqzN2/R+6yjg+oKT7HhBxDXsST1
	 MSMKMFhGlZK3ckYPR+HZPGOluGMk9UCJXo7FobkyiM4yN2+LoZnjHiA4Ss0feFMRBGc+b
	 upJJq1nuC4VXLUcYM7FRqf8OvU0rOlqzkjf7DOyFlcLfwurLlfofcOpCeKL5mBkDqrkMq
	 0NDG9qZqFtxLK2ykCk53W69tp16J2cqkuNkBTRdvVVw24dokL2vI0ycdJgrDIRCWzaZ85
	 Jb0Rzt+8QihS5M+zYBz6W4BAetxlhbwfU9q7dAhbWT2Sd9mAzqpS2ZFzVLlADBZgrOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538247;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=+Mmb+rOOlvc+3HSiLjhpzT8FH4QF397jIC3plYMA1f4=;
	b=ZHn3XuG8lnneLdf+6rNw3WZllUf1BJTa7q2WBQpBXrPiaELVBgrEdRPsepOz8qfMPgtN
	 FZYaF7dnSQyJxl8+V2NbvfUnMkWRUPM51Xn9pLbsoz9Vl7RVBs7o/JR4C0bfXOiIvRIxs
	 JmRyk104mV9Kz0nSYBFS0DBOwFStjy5NOYx36yXFsWR7tzpBWvu9WRX0brVghVDO9tNlO
	 e7F8MBkhJdEpIENwhvjfEXLXciktg8tnEkiTykgOe07lIKjbyvj5/d66cfib2FtNkFNIi
	 9apAXTgxcjDjLSpxxQ9SveE/TqlKrJgilBh3vZUMBnsJJVfnlApkEnN4ZVKePyzoN2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MGLcPDf+;
	arc=fail smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EEFD606A31D
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 20:10:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EEFD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MGLcPDf+
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c568849c81so248707e87.0
        for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 12:10:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797538245; cv=none;
        d=google.com; s=arc-20260327;
        b=L6jjutkHFEYIhJMH5+aZ+eUyUWvg7mGo2WxlYi/LWXMSRpVgbBrDyJBEwawEZhjECZ
         EIDLM8k+IYfU7a2B+dEb6wk5nsPX8XQQfldzcLgtzBJoFuKf2m0e5Jj39H5VhC1b7eyd
         QT+PNrVSuZNZMRN8QL/06Klduj8nb+cnvCk5amPrwZlVyAcDHo+NuvEEtYx4fvOy3Hzy
         Qxt05B8WoajxrZtim1U8ncHDLUdTT7OZNjkjR7fuzwSQAfJh4b2dvadt0TtywOrmWmh8
         TFnBvlkUEZfLIP9QSLlCakIfADQSeFqHhqSYppy5He34CJ+61po51+QmJNhUc9J+0Mw2
         Vlng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=+Mmb+rOOlvc+3HSiLjhpzT8FH4QF397jIC3plYMA1f4=;
        fh=lREKCon0M+dDDn6DAuNj1KIcXWYYTatyh/xvZzeuBFk=;
        b=rjNAgNpNNtt2G0fePBC2aslqrTzfsyMgibeKBSjjJLryk2YSGiopVggsbtQD4rKn34
         FtK369WqVU0M13T1agxZ/iolx8Oj/9bEypyZeBW6b5DDpzTvrQ/rwIqX4mgNqPXAPQt9
         gMd4ohAaCrwieGBMHwtgOVvFd4mHq6d8fnKOo1nRil1FX9xz9D6vxQCJCiAE0o8sJkEk
         7peXnj5pkQBfMJ31rQKDWkMtfK3LYhUVyh3mi9zjEC6ZMPe/hJB7/EY2cJdquM8dEPwC
         wnJnj24VEGRBROnxEc6sbF3zaT0xbpREtK0YrokpsJgWereLhQchdhE4BkQo8TGDJvt1
         jm7A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797538245; x=1798143045; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+Mmb+rOOlvc+3HSiLjhpzT8FH4QF397jIC3plYMA1f4=;
        b=MGLcPDf+mGYDg6TuvlkGXj3AgOCF2EUlzpYavm9GbwadKzYnsKWu0PEiADJZlxPrh3
         CdJV3niBg5SWc3bNZsySm31s/rclmmnd7Ce9Ztz3C2vpMhDELpXe8m9FIYvOb9qP2BL2
         +dPOeWRv+45aB1UxK7IqVgYo6b7KKDxybfuAmWUB93TAj98yrWLH0I+bsjMtltyG0++P
         RBtkrx6fmmRJ0e699ECc54RC8TfLe2QR10P5s83YCKTRPp29/MKETkH72EqoXvJYnKww
         23FTw66banQ7TQMmZDrQuWyVy5vQaM6MD0nAjkHI90V3gHBvqPO+r7mmsf0AsPXV7S1I
         te7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797538245; x=1798143045;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+Mmb+rOOlvc+3HSiLjhpzT8FH4QF397jIC3plYMA1f4=;
        b=gXDdXup7opIeNjW6CZKOSwTFXYpqrhovmUBzRx8Nk0QD4IuQefC4rUo6Obp3wZxyFN
         F10suL3/QHOeDFBGsAM3hJvP8HIfHHs4N0VpdQrEZ7xAAxQMRKF2G6hcDFyRPWyOI/OG
         omALMHZnzYH+oH0EzV++snZ+1yILEuTQvH7ll+yb8Dl+A3j9ScKB4ZNBa4vz+rS6IrUr
         YZe77LF5w/oBxEfupkRmd5xF/j3FZb3wbWagLhosA6nIgbOfyxyMK7IPe9ofcmYRtBoJ
         aetY4BnAltRY95BzqEzZ4u5iez70uFFixWrh39uTYWHDkPAklo+hvyeuxnWc8OMJ1lgc
         GSww==
X-Gm-Message-State: AB4q+uF8IfRIA6AvuUsPq3vAK9L5JujH1MMWMNrPFwYvd9PHS4YzM5Er
	5kzW4e1cRWYFyZw0SRynHW7/oXIgV0PZEu8HF45/ekA1RTsp+TXdCFdRxqYFSVerCQn+ehZHUug
	sI97bzEWM8+a/A0ha0bzsAn8TUpXlJq4=
X-Gm-Gg: AZFdTZebeZaGHKd7rQxz8SHaKSR+fQVvPWyyUrLwHOic2bOGx1WuiBvs8FzuC42sKii
	/QxD9sR+2eQZz9QruI2ogGiR2Qx98FpROOTvtfEnXpBEb9Uz3n+Tm5lCQ1FHjwBCm3dPCT7wF7q
	hQ9pSFh0NrbeDgBK6Qb6JZwGoLFXnFkcv4Z5CohnyNeb4bpTk3KdwK+PXk6WOvEyr/2DLBLRJKt
	t2f3w+1d9HUsQXyDqE9k76xkzbPTUq/WEiro/p8l27eEekhN/AkzWIQ54RW9vent51jAL5JzzmX
	oZMe/sKhvo1nFnvrRTEsX2qkT7YmV8TOvAjTqgPxTcVsOfiR75wvvDJTIzTh049+ab8M3jD16q/
	OVtcOXylt9mnOdU+TcACD0EhmEdKVqyQmm9jp4Oqe3ixfM71DJ8SyOTxcJAJoce0o6Xr2CeWw8f
	yQurby7WZN+FBHfnlHD6gjmbExpzP3Ua9t6gSTKv8BKN2hrA3xnrRM7nJHk0uLiMDwJAUkdxYJ3
	qd09DI8ADmJU67XT54r3RQFLGP5F42nALlnHH6ZOT/aG7XldmZQ0mNqSiZCCWnDXYGQViOgpkpX
	SA==
X-Received: by 2002:a05:6512:6191:b0:5be:3c86:f24a with SMTP id
 2adb3069b0e04-5c55af19dbamr891421e87.53.1797538245261; Thu, 17 Dec 2026
 12:10:45 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-c1-rwx0-prefetch-v1-1-b52fdaeda8c5@gmail.com> <sashiko-outbox-276051@kernel.org>
In-Reply-To: <sashiko-outbox-276051@kernel.org>
From: Shanay Soni <shanaysoni12@gmail.com>
Date: Fri, 18 Dec 2026 01:40:26 +0530
X-Gm-Features: Aa3M54o87lZG2Cw3P22yfrqoWDqaSCXd0egMuo-_7-QXQTYtVlxSimTd_K4tW8k
Message-ID: <CAGzeZ4agYPm2uZL2EVbZxVUknb4oMn6=MWbHnqXdfxKz7HBVvQ@mail.gmail.com>
Subject: Re: [PATCH] KVM: x86/mmu: Don't prefetch gPTEs that would create
 RWX=0 shadow EPT SPTEs
To: sashiko-reviews@lists.linux.dev, seanjc@google.com, pbonzini@redhat.com
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, Dec 18, 2026 at 00:57, sashiko-bot@kernel.org wrote:
> - [Low] KVM: x86/mmu: RWX=0 prefetch check always false on CONFIG_X86_32
> - [Low] KVM: x86/mmu: ignored EPT bit 10 bypasses RWX=0 prefetch check
> without MBEC

Thanks for the review. Both points are correct, but they apply equally
to the two existing users of the same expression, FNAME(sync_spte)() and
the WARN in make_spte():

  if ((pte_access | shadow_present_mask) == SHADOW_NONPRESENT_VALUE)

This patch deliberately mirrors what sync_spte() already does.

On 32-bit hosts, SHADOW_NONPRESENT_VALUE is 0 while the EPT
shadow_present_mask is VMX_EPT_SUPPRESS_VE_BIT, so the comparison can
never be true. That holds for sync_spte() and the WARN as well.

On bit 10, FNAME(gpte_access)() sets ACC_USER_EXEC_MASK from bit 10 even
when MBEC is disabled. So an R+XU non-leaf entry over an X+XU leaf
gives pte_access == ACC_USER_EXEC_MASK: the new check is skipped and the
WARN doesn't fire, but the SPTE is still not present from the CPU's
perspective.

I can send a v2 that adds a helper testing for "no hardware permission
bits", which takes MBEC into account and doesn't depend on
SHADOW_NONPRESENT_VALUE, and uses it in prefetch_gpte(), sync_spte() and
make_spte(). Sean, Paolo, would you prefer that, or keep this patch
minimal and do the helper as a follow-up?

Thanks,
Shanay
