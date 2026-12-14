Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278960;
	b=hcj+incAMrJOFWoYGkkCYtbe+pAz83cFaNSFwPnqlNQwT6p4MigwVZWz1WK2QhEFJvLS
	 gXYSZqtjEypFU4oRT8u7a0JCQtjpU8iSQi26jw+yXM4jXl/QQDY9WiQ74UxDdHHHyKAIE
	 PuFP0PPnOcQ+qywuD6IQqcG1Bk0vit75tWvpJnRlg3RCQE+VI/THQqiJX3547TdzBdzOU
	 +rx7QiHNpw6lItyjy3AbDPujDZQ4dRLBJBjapUEKI9Dk1Zaw89ojci52rucMxnHK30c6d
	 SjdqnMdHEwPp6KWWER1Hy69qlbIXFO/XWFi12D7AhMpqpfI+QO9xQzwWxmLrwU88bnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278960;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=VyfjRUZR+VH4mrjaKbH7pa9FlwwN94hJi0ucWIwuaDE=;
	b=JbLB/ECsOh2QWVGE1Vr+XnelpwHaSh2DYl8AZ1xtumwBYd/iBFEYxjg1TFNb1013IGwb
	 SQtBC8wV46fU5lblQ5O54MDdmUm5OMYNmCv/SdZnnfIFJKPT2hu3C12W2F1HFn0+GAE04
	 o70pdmLeDpNHoj0valiso7qbwmjzJV0Ia7VRegfwzZe/Btr2dewe8QXGUGygxHRHpcyky
	 nEDjNgj9sHgvL8FdO5PbFAEmXTBDLCTIt38OLQN++ZVtRPa7b+AXbR2CBPZ6OKAQ1PY1D
	 H/PBeoWTJQIimdQdjrdb/MDiJSxaJ3QHZMjJkLDqIMJ8RWOFWLyerekk0pwaoIDpfaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ahvlv59w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 562F4606A31D;
	Mon, 14 Dec 2026 20:09:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ahvlv59w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 134911F01564;
	Mon, 14 Dec 2026 20:09:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797278960;
	bh=VyfjRUZR+VH4mrjaKbH7pa9FlwwN94hJi0ucWIwuaDE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ahvlv59woFjZXYsxdujEL68i8dvbkJJyIXDb4q/af4db+0XIGY0EXf4TcECnaXFU1
	 DCTCK3er26lPvxzrNeIdhaU5rAdc71vTHqhbnv1UgiJuhsdaVB7HU6JPQhbM8qk/xb
	 8MtPA8L3otwm1Y2TFoM7CEC0AH/LS49FQQkE4im+CKlRdIMHkYgthAAEc8qu+zgIP8
	 cTQ9YjsZidvma/x8rchmPq9OqRwR98pf8qKQuYWls0kkMRwaQdq7251k/6+3OqsvJf
	 SFiTEiIXU1iH7QTs+1avc6htdM7V2ynEKTHhO4LROkwuKkeo2Za3Vh7av8PnGLXJIW
	 80/yaooSninlg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org,
	kvm@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Vitaly Kuznetsov <vkuznets@redhat.com>,
	Andreas Ziegler <dev@andreas-ziegler.de>
Subject: Re: [PATCH 6.6 0/5] KVM: x86: fix CONFIG_KVM_HYPERV=n build failures
Date: Mon, 14 Dec 2026 15:09:02 -0500
Message-ID: <2026-12-14-1-daily-reply-0001@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797220776.git.dev@andreas-ziegler.de>
References: <cover.1797220776.git.dev@andreas-ziegler.de>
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

> Linux 6.6.163 and 6.6.164 fail to build on x86 whenever CONFIG_KVM=y/m
> and CONFIG_KVM_HYPERV=n (still present on linux-6.6.y HEAD 5988c32aec6c,
> "Linux 6.6.164").

Queued the series for 6.6, thanks.

-- 
Thanks,
Sasha
