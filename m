Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618472;
	b=Rv3n1/17+8LZd4BZoh2/zdEZRh97a+qSmrcYQWXVMrwz67/lAh5Dr8OXAd8aNUWK+6TK
	 aZNwfEkOs+j5zi2tWlWfa9qccdZh7HNbumaNA1NohnwfP8asrz0/Bia91QCcsAFX48HQ7
	 bTUq/AjbE9TzkOs5HHOg+9rJ+JKIT5noennnp7Y6WYHJbj8GJqzCIVcCk7mcK18osJT/9
	 qkvQE1mOrbr1Z/JhvP+8/sUM0Rj3TItWgQTx/llHP5kkddH9HGGHbDVBTpzve4XrRGeHU
	 lXXiY59mDZG4erRKX/VSd/7mRd9PYQsIL+gcICqklX9Kkw7XTnJd93XiUDdHl11MeSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618472;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=RgLHmCdRtBmXsow5YznTtUEJrAaRnfHl3s32noJiHug=;
	b=NnvuGbdb6nWHaaSr0r5lhSx8Ohih1YVNokecxJwWCPNf+HmRxywQlqWpt+QUzZn9TgOs
	 2tk3/iLsCMEEqwarv8ANc4hXhN0LHPmo8Plz2mK8VkaW1lE9o9+P/s5CAfNv70/+1Tx0n
	 8GIj9ZoU8cKIij1dnZUyo8qDn5PFrQFAyKxBSPCUEc/Ug9dMkoRSUoNCm1632RcIXomy3
	 KvsFhrEKbyN4GU9D4gbK79wkd2MU4AvBe+jQAYKXeb0TPN3iD5z8HklO6y0W6+Kt/900D
	 XfIZgeiZfMsKF3y70qpISz2hoAfDh++cZBbSJlyV8FcuDPdMoSDxUWKHYMs3frSRuDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ExImu2OC;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FAE4606A6A3
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 18:27:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FAE4606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ExImu2OC
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-5735cd94235so2639959b6e.0
        for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 10:27:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797618471; x=1798223271; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RgLHmCdRtBmXsow5YznTtUEJrAaRnfHl3s32noJiHug=;
        b=ExImu2OC1FPZZ2qOqMh+YRFQVENzwysvjj2oW7S9hE/qSK8QDBlskf0CO7BKG5vzlJ
         M/314hYA8dHKzbzg3ikauMCitrwuWgCDHvPjknjEpxyKLuBNaThCnignZ79q05giUBaK
         39YWeciVHjQQ4Z05LNkru1bkpmwOgDHooP64DchMGhpJWkfLotETqPLzwek1DJsfPaZ3
         eAXs8ngohVoPG37m05zUc6bPaHnzNXRuLm3mRnPdF8k7NGw5i76kjgZdZhZ2pd1GHNqR
         IQA6xU7GINVWxwj4xVgkOrZPF0jzvh1YNUZTatE23EPSSFvtAPBxsPqUJgNEnwxLLH0P
         Om3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797618471; x=1798223271;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RgLHmCdRtBmXsow5YznTtUEJrAaRnfHl3s32noJiHug=;
        b=oiqo5ZFxZb1yl18xdX0ttn570lvZQnj/jSO5ugnJpPMk60vyNgybcDq1lf8XhbmpUU
         skv3Zv91JzP6VZWcYI/YTIUPqxsmGu/5AHYteRblp6AqA8LNCGAaKaPaj6GSNuV3tFyh
         DJsikDjUmr49OAfBl9y0iqP6JTgfojaREyOQKrHEZP59XyK83xvnjFf8z8C0IJy6A+Zz
         avnC3P0rX7eSMUxs59odh/RlPzKxRkAKHgZwaIK3TM/U9JE7aRC24rWnVTfuXWtHHH4r
         AlGXh3JbQ0WWm3rqMlhMHBdieK2RzCBc1FHqE4muOkJY0kbDWXKdYl442wIDy+vPcLmC
         V3xg==
X-Forwarded-Encrypted: i=1; AL+hErGTYLUZ6xSV+6IQUhMzr8D1v2pRQgTIaEB8TfFoTS6FKx/QWCYuVO87Xqfpkgb4S48pTWE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJsoCGYVKBNofFfbonqowu7N6Q4zjLDMaJqMf4URDMEs88NCYX
	z1ZfcjfM5pGDDRTYHjefH1VtBTs/EVkyVFgEZL4o7WqfLlVea0XMGyE69PfQ6Ny4PctyUVxor0Z
	kZQcTx/eh8BTzlnOps2jU2i1R5ScxirDzpg==
X-Received: from iohp25.prod.google.com ([2002:a05:6602:24b9:b0:9e9:e318:2af9])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:2389:b0:572:75e6:1d0e with SMTP id 5614622812f47-583bcc414b1mr2496502b6e.5.1797618470789;
 Fri, 18 Dec 2026 10:27:50 -0800 (PST)
Date: Fri, 18 Dec 2026 18:27:49 +0000
In-Reply-To: <20261217-b4-pci-link-up-timeout-v2-3-4a120cfcc83f@amd.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217-b4-pci-link-up-timeout-v2-0-4a120cfcc83f@amd.com> <20261217-b4-pci-link-up-timeout-v2-3-4a120cfcc83f@amd.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218182749.2253560-1-rathodpriyank@google.com>
Subject: Re: [PATCH v2 3/3] PCI: Extend link-up delay for AMD Pensando Vulcano
 upstream port
From: Priyank Rathod <rathodpriyank@google.com>
To: Brett Creeley <brett.creeley@amd.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Yishai Hadas <yishaih@nvidia.com>, Shameer Kolothum <skolothumtho@nvidia.com>, 
	Kevin Tian <kevin.tian@intel.com>, Alex Williamson <alex@shazbot.org>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Lukas Wunner <lukas@wunner.de>, 
	"=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, Eric Joyner <eric.joyner@amd.com>, 
	"Nikhil P. Rao" <nikhil.rao@amd.com>, netdev@vger.kernel.org, kvm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hey Brett,

One minor note on setting this on the parent bridge in
DECLARE_PCI_FIXUP_FINAL: on hotplug slots, board_added() runs
pciehp_check_link_status() before pciehp_configure_device(), so the
fixup won't have run yet on initial hot-add (only on subsequent
DPC/SBR). Also, clearing `bridge->link_up_delay` when the child is
removed would avoid keeping the 20s timeout on the port if another
card is hot-added into that slot later.

Thanks,
Priyank
