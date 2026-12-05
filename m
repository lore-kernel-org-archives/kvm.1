Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796474936;
	b=SX0ay10GSm3gVG2M0XVLj75bHM9RlqLooEbIsv283FVsVdhZv8BQdQhFaJuIL8LfwYDC
	 5b+8mAOpxFodquBf25agVGnB+tcY0p2UW1qFtF9UfMunOmSmXGpki+LgYx+asQ5hQxG3i
	 xY3yNwmlAQP1XhowFATSw9DZQObaDUTvHHjolg05RbPZHZTXEhRc7R51mNThUzcxzxjzK
	 ua3h5WK9kSeSD1biTu82XgY0NOqyGQ1UKJPVpXqEO+p4db9Jy99kxFD7H2VWG/QIV7L6F
	 CSC6rFezRVo+1K1GTQW3vY8tgvIESHf16d0nm+5tOYioouD7GJbe5/TJEkfAl7nzOgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796474936;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=8hw1MT1o9NJ6pcpEkbL4XTZS6iSFLQJzykpprGeQty8=;
	b=LIbLGhR98EzxWC1qMpn1vBye6H4n+nBCqy4OsY4R4ZGnveIA+NH9QeUzKwoRj9/Bpkh2
	 k9gDNqBgHAO0pqVFhU5Hzkjq612zG0ByNWbZYTFy//gCWBJpP1L3slqqL6myBd9rx9KB9
	 wVH+eh/q5K05P8VnIAGfLeN91wDM5h1xPMEqm9btXhq8wd8AFpjrVMT7q7vklPi6FdXK3
	 BCZfAPcRve0oYMiPD5BfcWy7EXkimZm2bDV/eQr000mK5tXC87tTlzbokwTGVpNUrB/6k
	 WzZrvRY/lx7VPfeQR0YtKSquqeYJZoESgDfgoHm1UURob/L3GmA9nt5Rcpyeexw/VcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fck3QhWR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B7FD606A682;
	Sat,  5 Dec 2026 12:48:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fck3QhWR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36BA71F00A07;
	Sat,  5 Dec 2026 12:48:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796474936;
	bh=8hw1MT1o9NJ6pcpEkbL4XTZS6iSFLQJzykpprGeQty8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Fck3QhWRYCR8Y+jARCM/zpTTZUYBh24R2L9R0sxbLc5bJ8XnVWeQ9OgKgYCoM/Ewn
	 sKBjkq+2kpSSPT7ORxb+FXmOtQ1p/3mLtLttKTWxXTOUV0rvXODqzlC1yVoBBNizI3
	 jHIhtYnpbf3ZhMl5tODWCGud+DIXOyuYUwEt2yWD0dUE1RPvHrJgXXp2ttpgKw9lm+
	 YNiTNMQCi6kayNlZYtSPft5nUslN3Dl65tlahkbcFT+kEktjZkUoK4IWWLA2vwZbZ1
	 pUnK6HykzRdVW3YVYWc4LtNzwEB+UITP7g35icSdhKTwrCkmdbVoY2EXBkyXb4SVWf
	 HmxtVvazeoDvQ==
From: Sasha Levin <sashal@kernel.org>
To: linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Sean Christopherson <seanjc@google.com>,
	stable@vger.kernel.org,
	Chris Mason <mason@kernel.org>,
	Stefan Teodorescu <fane@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Subject: Re: [PATCH 6.6.y 02/17] KVM: x86/mmu: Flush TLBs if child SPTE is zapped when splitting a huge SPTE
Date: Sat,  5 Dec 2026 07:48:47 -0500
Message-ID: <2026-12-04-2-daily-reply-0002@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204180337.2168031-3-pbonzini@redhat.com>
References: <20261204180337.2168031-3-pbonzini@redhat.com>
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

> [ Upstream commit d31322f7c0003c4b3cba9d44c85fd73aa877c9f9 ]
>
> Queue a TLB flush when eagerly splitting a huge SPTE and adding a child
> SPTE to the rmap fails due to hitting the recycle threshold.

Queued the series for 6.6, thanks.

-- 
Thanks,
Sasha
