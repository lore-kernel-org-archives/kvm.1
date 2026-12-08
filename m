Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796765423;
	b=aYAB//ol36TftI7IIfmg6TdOtdY5RpGK06AiLhtYcLqQ/Ot6wbOBGEr/0IpUFTkEmTwF
	 6LpB5a36cxSdLq6L+B7h6ALEaZKknH/oEGRYz+UWQuSjjJCJzs0fnhMRwurtbV9O4XU6t
	 jR+eCSURmNM2pPVx3XiwlQ/WBOc29umK/Q8kSnvEgkpevz6+vzLm1IxjA+0/Y4g6Lnhqq
	 IEVaaVNWeHYxEys/P4vE0EQDhRUtA8tGJVN5I/Bii1acJkSvTzKGYdSJF1awB790XseSW
	 vctIBxjqFJv+ShZSDqSTdVWIs99DLB8WnQhOYWd4SuPkSvyXS2GfeikG080MW1knkkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ScQ2l5REaSxvL+5rPadeVLIRlvXxv0Imwq89Fa/MuuI=;
	b=TP+pnOILE4heyhPlpkeMOqkMu0JoSbcVgVQwttk+EbjFyOrpp2H6n3Auxsnz4Yl2LCo1
	 IKk6NNQeum539EpGRuZurCKDfMh0pyEoK4pIj+KztciaRTQ1G5Hkn0NkAVNT+Th8mvpzl
	 zccXCNFrWzFiLIxuqb3MK4H5BZ9ihibusRFEeLJ+9Dde36/qgBgWf2HZ6x/3bAJxOi33z
	 IEIJFnmgf2OIdEYgW5ws0v7NbWCxNOLCZDQdabp/E33J05QHF1G7JT9vcfbbzOXcEI3dX
	 41ibLTzQE+kjEn3dIwZ//9L+o7MMR+l/fnMKkwuiwp7MabIgzdyynhbfAcndfSehqEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KzGLShQn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD5F9606A334
	for <kvm@vger.kernel.org>; Tue,  8 Dec 2026 21:30:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD5F9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KzGLShQn
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-55df91cf1e0so77941cf.0
        for <kvm@vger.kernel.org>; Tue, 08 Dec 2026 13:30:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796765422; cv=none;
        d=google.com; s=arc-20260327;
        b=Qctme1fr6iEhwtCfTYpp0zNGqp++BaUu2Q+IWUyTIGr5eatUUI9JlEc3xWKqTQBmek
         mYVf0lEy/r6g8NlLXWGKXrurN9NjYkcH1USikHlVY6Wm52bG8CTLxBEP+fPYSpVfFAzm
         0Bvhg5Z0xFIGRhB67EDDZODKY/6FzyT00ujY7Byi3WzbcdJb0rTV/4bYTy9m27MuLqFK
         d/FjnDqCHf4SpCdHZKIWCa5aNzrKYzSfEhCed0yDwXA0nrIO3HCjn+QaHC56XsZusb2J
         zP7nhNKBjxCmEXKu1Mk95GtYXaMANLQB5u9e2trFhmC9D5tttbq29YbBLROrbq2UKTj/
         xJUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ScQ2l5REaSxvL+5rPadeVLIRlvXxv0Imwq89Fa/MuuI=;
        fh=/VEpnx1dEKeYBKH1CzR9pcaLGp2YxYCpzOvlnkYaz/U=;
        b=ZHMlVW7oB9VQVWi4zXEexEphlPcrwb9N44VXUs5Xr7w/9YY2qnZ0NisPfEDE4Od1Zr
         16pGIUUXmC+g7NX4kbNQix8pvIYuyZqBjFcwx4TmtM0E6gorXyM6mSMzLXXq9hI5NgAn
         pP0RM6D3WHIKH2RT9pNLVKt8QAmtER8740ZyQAHew8KwYxZlRT1wIYqJKZCqvVxMVl/l
         RQihqa9q+YsmraQFIgzTlHu2WKf1HJ0pwazCeB0zBLI/RBs50/gr6OeOGQnNRCREnLWO
         x+5FWf9a+8jOg9Vnat2KtJX7Sq3YvnU9myZ8nvmGXQvPc8Ewsg7hP/peGoHSb2q9nFOE
         /aLQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796765422; x=1797370222; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ScQ2l5REaSxvL+5rPadeVLIRlvXxv0Imwq89Fa/MuuI=;
        b=KzGLShQnxEz7q8z6/1NSIFKHhrqyjRNKyt+l+AGvIDgUdyy41C02HVrqYcSJ1yhxya
         LhjkwQcMX4rMjHMLZY+BFw0RTvM+vPXxAMcw607m6tY1wGxh0qs2cgNs2cdbjyWHiB3I
         mZvYaZHh9uUMDpE+Fy4ZiRFFimwGClajXj22zj/tVIXshexJCMEpUu064ubwXucFN0B2
         HGM5Ne7veTgiBVzjc4AoGXVh2kNesr6Pi14SoSunSmboG2yVk2IvFeyThsKekUpCHl9P
         PMiiEl4VQHBBnZMcB7HDd/HYxcmaioitLsB6PPbkV02lOpYPnSAzXBbcahvzfyaOmTzz
         40nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765422; x=1797370222;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ScQ2l5REaSxvL+5rPadeVLIRlvXxv0Imwq89Fa/MuuI=;
        b=rw98bh/CnOQru1Pucgva7xPFrjtvEVV1OeQHfenCkiZVU6JmTgclij2hE+iBxfDjLU
         ZV40b1lcXkQxASub/r9iQ6xDqqWAnxW/2hemYCHOJmd06GnBIKv7sizYbouZSZmHlJ7G
         xwy5Dg7+rp+RqhnqsS2z925+TzRY+Dblf5Xks+sQ8mHAlzs5NWDT/hkm+8O32JVMF/BD
         ODFwyvmj+z1/fgZXDoisEZ13G04yHhtzYwe5dYhwE4horIg4ktgtQNJhkF0HQgR/3GG6
         AcQIEl4l16UbxLgUsM0fHnasttB+8Zo2ibKlYcJRIX/YnjhIZbNkh9wqss1gZNcAujrn
         fduQ==
X-Forwarded-Encrypted: i=1; AL+hErGcXVKi3XAtm+p5lnN9LOfXPB/K8VFmiI38QoM6kTcYAqF/UzipulBHZ6lHKOqIaGvgtJg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ZQutHaHJEGh94+13aLLBEVmmhdloNzEj0DvpA3d/n/1E8dH/8
	GarkauUDXhnCftd4ghWWY/6x/llLkbJPs6rttUp6ePnZ1L6X2DnjwiUGFxUey7nUZpxET88gOwK
	NXvg7P0H7+sqHIju9JEUjRwouHJVWen7NlSBMX7yk
X-Gm-Gg: AZFdTZcP65MMGTy/ihx90n7hpEjOKvD7Jq1fipZ6vCM28VPF123Zy+ASLbFpWy/he/A
	NbDUwN0gSVGImxjvtNh4DkJpL4Hustix+oZ7sbB/TDea8swl517jW9L7HHkv1/qtVvRXKHob7rX
	G+pSFvocVZ09Y3L42BdGBQBywXdJ/RFkuXNDnzuE+4VqVVPISdggH0q+ztcYFtyOW08+Rav69v2
	i3gZoK9Hc42NL5A1OIDMsjNraRJqq6zHWOehDLWBGR/+/ePsSl89qLburqGsrBbs82NKgRjyeQd
	8VNviIFIjA/SFP2gUajZFpeRmgD/wXSQas2WBNmgEpl9foCTjz4A3PQzGusR7jl5WdvDFscm5P8
	YWl4klmjr5H4IPyEBw152or/EZzqtjbciyatAQOAYxdKSrUJTTdwEg3fw
X-Received: by 2002:a05:622a:8b02:b0:533:9731:f0f1 with SMTP id
 d75a77b69052e-55e7d40f45cmr2416261cf.10.1796765421295; Tue, 08 Dec 2026
 13:30:21 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208210318.1017053-1-yosry@kernel.org>
In-Reply-To: <20261208210318.1017053-1-yosry@kernel.org>
From: Andrei Vagin <avagin@google.com>
Date: Tue, 8 Dec 2026 13:30:08 -0800
X-Gm-Features: Aa3M54pwrF45o0hwo19IrVdcV8T8USc8JzlPLwOHsoodlV6P8t_4MF3nv2y8_qs
Message-ID: <CAEWA0a53npu5Y8Ga8XqHp+KEN-T6gY0o2xHkLDAO3Z4Txc=SFQ@mail.gmail.com>
Subject: Re: [PATCH] KVM: nSVM: Drop redundant clears of nmi_l1_to_l2 and soft_int_injected
To: Yosry Ahmed <yosry@kernel.org>
Cc: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 1:03=E2=80=AFPM Yosry Ahmed <yosry@kernel.org> wrote=
:
>
> Commit 8998e1d012f3 ("KVM: nSVM: Clear tracking of L1->L2 NMI and soft
> IRQ on nested #VMEXIT") moved clearing svm->nmi_l1_to_l2 and
> svm->soft_int_injected from nested_svm_vmrun()'s failure path into
> nested_svm_vmexit().  However, commit b709087e9e54 ("KVM: nSVM: Restrict
> mapping vmcb12 on nested VMRUN") in the same series accidentally
> re-introduced them in nested_svm_vmrun().
>
> Drop the redundant clears in nested_svm_vmrun(), as nested_svm_vmexit()
> unconditionally clears both flags before returning to L1 and nothing
> inspects them during nested_svm_vmexit().
>
> Reported-by: Andrei Vagin <avagin@google.com>

Acked-by: Andrei Vagin <avagin@google.com>

> Signed-off-by: Yosry Ahmed <yosry@kernel.org>

Thanks,
Andrei
