Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796239357;
	b=Km7Ud8EYSarMpeI53cmsae3+8orcIQP4LkFZvZA7PdaABk5LeOohqZXvIvSbr72ejKUk
	 44dg4P7E++FmpD88VvLvRJkgPRkq6FJhDKOoyT9iS5iiju2VK+/Tr7nVg/7eZIcwiZj/o
	 70QhJX8DRiYrQQoi7b2qOYa7zi7+7W1i52kUPbM7pe5/lUfN5YY0/Btk9A+KGzwPzaEvL
	 g0VlSaWg9Xpvj162orfg6KnZyoMZUtTlQq7DMB5U2pjPhDuMq/VMW8N7EJWmN+oRZ00Ea
	 Np6KB53eLzhCPU4bnARvbwuMCyJ8wKKbaGBRgk1EGjA9V31U5Q5GYvUlX3eS1K9XdTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796239357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Nrz8p5NvNKZSKD8VYCrqCW0sW1ljdvUD9d9xBXCsx3E=;
	b=03k8UVUWxvND2pYtheeHxMq+xcxldS1ZSyT5NB5dihria6V4Fil+JyNdQcVAKksLEOBA
	 MkG2rasLl1HJLbzwSW9RLF5UqBuWpQsYQ7sb9ZDdAqtztJJzKXD+B7o7KOfx2t8K5Ihco
	 Ekzcjr5KHNcB69SCJyr7pVc6AIbT7CF/4qKYtrwORyWY150sQ1A2cyYkYgZKnhzrN2GvF
	 adW8gq/T4jZWwDL23FuRda25IQqsd4zyTzYhFd5Dw4craOIYAQnePDlF6tWC6C0ftYAyx
	 NbqZeagviPMJgdxu1VSWiSSEf5UW2JJ/8gMMhu0L22Ua0C9RxyLO8hxyGj6W0nEKUOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FbCe5i1k;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79F5F606A322
	for <kvm@vger.kernel.org>; Wed,  2 Dec 2026 19:22:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79F5F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FbCe5i1k
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c515369b627so1542903666b.1
        for <kvm@vger.kernel.org>; Wed, 02 Dec 2026 11:22:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796239356; cv=none;
        d=google.com; s=arc-20260327;
        b=YcATXkwmeNDAhs3/lpKUKDhSyDoALSlh4vopWqNEYhp5EWiTBRPQV+CRMx5Qq/DSah
         BCmeRjlIaHZI/7n4EL37V+lHA5r0tcsdtNUJP6vCWfdVHZTYZBNBECC4vqkIRsCUKu0h
         gUy+eZRAv5RJ2HOyG2G2deTfC383EF3sxP8JBh2YSzcXxdsXXKOUM10nN4kRzxdnYL8e
         VfXsccFm3T5vC8Mk1XRTE2fwi8xMuokgwquBRdyiEF2bcSlUW1eM+nJoFU0NInq1o8wg
         KXiBkQdut90o7f4jESKs1Y9c9iMQIBdmHCEK0xC06uBQnENOLKd8GX5NJ1XSWC8iR7QU
         g/DA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Nrz8p5NvNKZSKD8VYCrqCW0sW1ljdvUD9d9xBXCsx3E=;
        fh=Luryjfcb8sYbZoUq9Bdhtu7/+qfSSUcdFJ89aT3E+h8=;
        b=n5x+4VLa6/PXv1yCViIvjUVMp+sUbLVWEdvza/gyf8YgfCoBDg3kTwOJ1n1v2994Fy
         arWbIF0R6DVcd7R/8iD4CQd0xhnlijeuhqQ29LDK8M/R7G5isVSGswR0IamLaxiXnVDr
         amftxtNMuJRg5NffHBRlXqT1HhHiuvGtD2tw1NcZqyJH6DQu8l/RY58roiHAcC6NQUj2
         sUsXWmlHiSm3xxtVcSo06Q87V6WBZ8DhsdzZTHRWpWLGkHOipMtvSC1em5wDGsm/RfSj
         4OJTobbGBgv+gto9Wz9OcHhJjc/Cqgik1yjXnI0KViqNUO1uJwdHzlx472Mr8My6stiw
         6Wsg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796239356; x=1796844156; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Nrz8p5NvNKZSKD8VYCrqCW0sW1ljdvUD9d9xBXCsx3E=;
        b=FbCe5i1kzT23dvyuYFcWl8HLpITmYHP5t7q77/FxiBaCtZl99l5kERpX8KJJaz0TBb
         g8i5h31tyMyVCsG2chl6am9QV5JhtXlOj0z/svzlX2ZNbEqPy5Tu5HaZ3l4/lHKJqlhq
         ofT+7XTc20U8NbKj9P7vjIriNi3P/ZQSEJKFV8KTSxUXVXbREXIwQsRePtLjlWJ3v4sR
         gUBp40B0A0o0Tw9C0Jn0T5MjOCho5rn6WqrTDY4WXE38o75hOHOUVFTMbbaH608fwtWf
         1M9My4cu03QQlr/JnosZmLyPJobelQZU4ijGoPgi4lKEAOE+JAqh5AVuxfLzaPDrbKdf
         fJow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796239356; x=1796844156;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nrz8p5NvNKZSKD8VYCrqCW0sW1ljdvUD9d9xBXCsx3E=;
        b=QqS8Mpssf7/lBFpJw4LjwG9/JCYjtIRIyzJCfwWdXWuS36H39blU+m2AsMHwucDQFy
         eZIKj1reTDH09NlPup14YbGhDizC1WCOvXokrV+7MDbAfHrECfn+oAhxrcyEy30ceZZn
         c/fNTb7we/qdaxGNm7gooWj0EzCwFOU6lSkU9BmRQO9SglYKIhqae9fitKGe1Ejy9DI8
         DvclE2YrXArqYy2AjCQfo6pt/UXTnKgfjZ0dm7nYsK3CA3FP/Y04yLmYz4k/rFc+5u/h
         6iPcavNL8XQWOdM/Sz8dlxDJt7AAuGh9ILDok3gyJXq6Z1Z/0Wr4TJVtA7ZCH+W5nBBu
         q9UA==
X-Forwarded-Encrypted: i=1; AL+hErFoR0Csb/nc/oadyDkiyOysMM+tY941kDijR6SKeoTHrp35G39Bg1bdriYZg3XnG8pvXKg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Z0SiUbt3wLRZBOYgM5VaB87dg/VVLh2ziG9hrCa0prc4HrFDD
	WN0/vVDxuRXz0oCCKRR0gpTjMkpZjZhq5SnoPyB7ICEPWdKExdaPxNnUUQ7vL1WtzG6UMHSsWHP
	0WkOyS1ZrUnw2ZQFjmZVcxE+e6alLA/0GhtK7QJaY
X-Gm-Gg: AZFdTZcmQFGJX6iIx4GF5WAtIUtZJt/wCMZ9pQdhoNCHC22l+kB1Q54Fzv+1Ul27Oc5
	/SYEJgZg5I4ZABDFzskJHw+F6fgn/EZ3B2zbEy5JvRjRoqwlLj6eIpguxoQM5ilXIsDw+x+Z08t
	ruwtsAAsOYSJeowblzTir1xmnZ5uwwzhXzBx0E0XF2JLIxtBH+3cI4x3R763qoWULEe2LxcKM9L
	rm88IdawSKFWzNEvUEu+OZwQ7/E1NIpWr4i1d0quijdmVuL5DVCoXlWcWlj5P6HnBL+wzT4u18j
	URPwoNSh4fYAadh1RVb0s22uOV+877krRwdUTQTw0i18dWcgx3dXJ3CRqBfXpcQMf+S8A2XnwJa
	yW9WSWdZh21kFs33ftnKS+/2mlwPQDn/VCMA7lbGcroq6lYGyvGzKWGNrrqOOswq9wabWyjPytD
	OTGm6tGyQVlJoQYD1O6QMD3V03WDQ8fXtVAokHwf74QGv57CI9FcjFm/LvFG3kErMEtwMRQLy6e
	9nmVhXM
X-Received: by 2002:a17:907:948e:b0:c51:3b09:f7f8 with SMTP id
 a640c23a62f3a-c513b09f8eamr3166905066b.25.1796239355344; Wed, 02 Dec 2026
 11:22:35 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202091824.25209-1-kq5y@proton.me>
In-Reply-To: <20261202091824.25209-1-kq5y@proton.me>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 14:21:57 -0500
X-Gm-Features: Aa3M54rSN8NkA6VMeeoV8kA1YIj4-9m4dqfEA2swBJuqLv496gNt2oDyDaUctd8
Message-ID: <CADrL8HV7Ya2PpK6tGhuuDyVDBdyn=9kSPsccxuz4b3V82Y_42g@mail.gmail.com>
Subject: Re: [PATCH] KVM: Account dirty ring backing pages to the active memcg
To: kq5y <kq5y@proton.me>
Cc: Paolo Bonzini <pbonzini@redhat.com>, Sean Christopherson <seanjc@google.com>, 
	"kvm@vger.kernel.org" <kvm@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 4:18=E2=80=AFAM kq5y <kq5y@proton.me> wrote:
>
> KVM allocates each vCPU dirty ring with vzalloc(), which uses
> GFP_KERNEL without __GFP_ACCOUNT.  Unlike other long-lived KVM
> resources, the ring backing pages are therefore not charged to the
> active memory cgroup.
>
> Use __vmalloc() with GFP_KERNEL_ACCOUNT and retain __GFP_ZERO to
> preserve the ring initialization semantics.  This keeps the vmalloc
> address required by kvm_dirty_ring_get_page() while accounting the
> backing pages to the active memory cgroup.
>
> OpenAI Codex was used for source analysis, reproducer development, and
> preparation of this patch and changelog.  The change was built for arm64
> without new diagnostics, passed scripts/checkpatch.pl, and was tested by
> comparing dirty-ring allocation before and after the change.
>
> Fixes: fb04a1eddb1a65b6588a021bdc132270d5ae48bb ("KVM: X86: Implement rin=
g-based dirty memory tracking")
> Signed-off-by: Shu Takahashi (Velcore Consulting Inc.) <kq5y@proton.me>

Feel free to add:

Reviewed-by: James Houghton <jthoughton@google.com>
