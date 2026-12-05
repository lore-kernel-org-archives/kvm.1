Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796474935;
	b=2Dmp+bitWEsOYDVA6yn5FYvKw5gs5T00jLkjoQSRUtYQOcmArgOCo7caJaapwM7J9Yxa
	 9bjycro2BjJ+mpEJ8wlzp79qPzF3HCkF+sXQqJhJzHwIpcJtNX0UR7QRiA3Y/O4+Xplx7
	 qvyhfY6hTIso29AZFB1fwmwuwY2keSnWPJgu2dg7KFgxyjlczfIfXhd+7ZWdHGbvlGKFm
	 FDjYr9j7UDUpYXTcXiyZTe7G1mA76eD04I7lO2b3cQBSLuUE1ujazr3fP98XFDTUyA5Io
	 8/3gEYW8BE57ntsiFBi+6rNdBxGmM2G1t0nb3RLf4OioTTkqTTv0IxfXpOrqY+jZOjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796474935;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=GPbBCetucVlG8n5GC7VB1ymAZ9pBNjw6uixkAjbWdLE=;
	b=VJey3ssC1C8wY0r+tIshT/++6gaGO8WVfV/6e2ERaTZ4Ksklx7cEJzJKIVQ4Um5kiASV
	 rh74vJ82wMG+OQNBkf7nsBFL2VL5xaSMU7rj19EgEjmSy+ewO05+7MdP1rTyMIqAWcQLq
	 cp+OTisAt+peXDxqR+FSG0S0b0GpAZ/WtBhfHLlryclvDLfuZqrQWxZzy23/Y2NKOuoBI
	 SstDDIwyXoog2H6AiiwehPVn+aMgPpvXMSKxUS4ses/6NcFXUfWh6FEbTX/L84peIbaxi
	 IMqtbP8rb8VyN2WVWym3/8gHZQg1MP2MnwX2P/R9/o8CIcs+5QjFuhPJeP9azZeaGQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Cj6/V9bJ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AD0C606A322;
	Sat,  5 Dec 2026 12:48:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cj6/V9bJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E43EA1F00936;
	Sat,  5 Dec 2026 12:48:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796474934;
	bh=GPbBCetucVlG8n5GC7VB1ymAZ9pBNjw6uixkAjbWdLE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Cj6/V9bJ6wW3o/XKKI+Ge5RZhWiQau817cptdzr9isoI2q0aKf3X6efxBttcQU+lN
	 zs7H3FbLKwTZQ11L4YEM4Fi2lC3hp9SA6yCNelavmROJ2rJXcGonntde7KkrCW55nw
	 UJgZ49p1HVsWYRQ3IxPBeiC47j94kvi3+xnPeCqIoYC4d5d27oHBo99/nW8CFSaTFx
	 zIeedcWo5adTXzRGdbuptdTayGHpfzKdIGy9G6ei8hJKQULV22l3WykN5pSUDjYcny
	 sOIhDUeerdNcIRtxmrv3bbUDVrlDTkY+CTeiCBPl4PgK/VpKcent9f8ExpPi2PjvIC
	 nnnCVCrEzy56Q==
From: Sasha Levin <sashal@kernel.org>
To: linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Sean Christopherson <seanjc@google.com>,
	stable@vger.kernel.org,
	Chris Mason <mason@kernel.org>,
	Stefan Teodorescu <fane@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Subject: Re: [PATCH 6.18.y 02/17] KVM: x86/mmu: Flush TLBs if child SPTE is zapped when splitting a huge SPTE
Date: Sat,  5 Dec 2026 07:48:46 -0500
Message-ID: <2026-12-04-2-daily-reply-0001@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204180059.2165490-3-pbonzini@redhat.com>
References: <20261204180059.2165490-3-pbonzini@redhat.com>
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

Queued your 6.18 and 6.12 series, and the upstream commits for 7.3,
thanks.

-- 
Thanks,
Sasha
