Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182785;
	b=SFk3r+kdQpcR6NXUjycZGtnA9j393Tq0i0I1jlLrni7FMDW9u/saKy2W7jsFujxDwQG8
	 pq8qSvAdA534kjpm9BguAa1JWSlLp5jwSPDXAjAq1/XMc8K/bh9W2+MlP/NXELNzIg++B
	 bgmyiYunK2HF9eHsdisLpXjaqFR5YgbmAYJr068ZOINltehBwddrTd6zWlYpQYfCxCCvQ
	 GMpP4KCudQ3/KpezpASC2pmxhKP2QqmNlLHzzywbMmKhjEF+xK7y1wtVl87teivLNR7eM
	 Au7ljbwvYGU2rpfBNg5OwBX0nI4/vy33ECMNAT+BOkZq4uJuXVAImuPCFKQYpMojD8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182785;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=3ec4vvnXTyng4xsLbfu/+YjpE2Uz9M37ezjEX0k+/sU=;
	b=3LAr+g0JhY9hDxvyxAKOwRRgYW54B6GVTDR0kmqX6VeC6pKWEahAHrd6IX/1I7yOrdYa
	 5gZi5TLkMJdmjw+7nvzJoePcmwRJP/j+BErttjgJc2R4NW6vlS5GPIUq4Pls/bAZKcq57
	 HUksLP2NPCNl24cdb5VpU8L2iaAxo9gUY7uyFhDk3fZJw1wFfOEHMG5qUhHXGFQS5YG7W
	 FIxB2Ky1j9eFt+cOKpEJDWkJKBYOxHjEIyA/wH2zMzuH24cSLM9fsPVGDRW/IKNkgPTu4
	 r4zVpP22uvq7+bEzx9PX8J2qmRlkVtsZXVcbrlWnTsU2u3i3AnU+2H0Aq4WQwcOpthg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bsCh/XWC";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99420606A31D;
	Sun, 13 Dec 2026 17:26:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bsCh/XWC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EFF71F0156B;
	Sun, 13 Dec 2026 17:26:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797182785;
	bh=3ec4vvnXTyng4xsLbfu/+YjpE2Uz9M37ezjEX0k+/sU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bsCh/XWC+uKJEMs4FJej3C4NMp6SWbU8U5f7wvd6VZpM5TqfivaNDUy7Mu0g/5rRu
	 4Znwgu8DqiSUFudF6Y2IQO1DVqokoOQwg+hH9dsHAAUhF/Nz6H7LP35vqMrq55Sahx
	 fG+dL/Qr8az7hC9Rr/IADnSa5E8b3OSp+K0KKPs5ryaOBjZwfsp9IfKh4ZQQumiA8n
	 eeAJ2kPt2bpsyO66KPromGNZ61thp/Q91CHij4qA5f3LoyQGsz7YwROpLkCOCHnSxf
	 KtJh2sb6XDVb+w9gCUuLgU8YkLFfv/+SnNIjip0YZ125guviQ2gCeRYnnEp/jbyRQo
	 in3zZm28Znf8w==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	alex.williamson@nvidia.com,
	alex@shazbot.org,
	kvm@vger.kernel.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.12.y] vfio: Reject a second cdev open before mutating shared device state
Date: Sun, 13 Dec 2026 12:25:59 -0500
Message-ID: <2026-12-13-1-daily-reply-0017@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213-vfiocdev-612-v1-1-6136eb503fd4@certik.com>
References: <20261213-vfiocdev-612-v1-1-6136eb503fd4@certik.com>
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

> commit 258ba46543abdd36844f04bba8b4022a5731d873 upstream.

Queued for 6.12, thanks.

-- 
Thanks,
Sasha
