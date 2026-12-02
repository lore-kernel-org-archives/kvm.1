Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796250170;
	b=wljD91R+kSeiajmRUdFQhoLxUDSAgFvGRoZkE3qHJxNdeCLTh1BnAH+hUHcSpXJSSSQD
	 dvcrZfkZ8CxITW5hksSaS2IWebLRAl4r3ytlMsQ8XwVeZ6vX9Ralu+SFTYzyd01ZkEFLH
	 K79A/N0+dswUr8Ozw746N+GJIb7KKD8XVmbwY0LfIWCcC9huO+klb63dgR8K/isaljAGg
	 fkHytM9Xu+Zd4rXhb7M13YF1V73IbMAO/wv0exUPF2B3zHYdevtazvxb6+ii+/9wHQ6Ms
	 pBw4XP5tqIHzbJ+/IPZawVfPjYWeB5pP1TeCjFs4wQBqdK7uzNzeQSpWs4nFBLA6xMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796250170;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=myldf61y7RJwSxRFVaDN/H6DBgJO9zlYrAoK4GEQdQc=;
	b=11RDR8685hkYr+oqPircY6Gd2GsEiunC2A42+saF6U3dueTH1B3+uyLF5rozMhNkUkuC
	 DvcT8brYzJEZozAKSlQcWirmt5Sf8Hl/MRE10nrD9ooP3shPpH6JGawzM9XGd/Pw2Wf5x
	 aOB9WxDKKYptjVk7ue39c0duoekfzTJa/kRvNaFn6BMAgTXLFSpb0dS8vbT7IpBVeErPT
	 RXeWIh6M8URtCEJFqxcmTC3cP3vpDiC+69IusqacGffRRSQZtWBxLo9ZMH2Z5/adFM2gM
	 Nm1qGYYG5pQriqL9ihoWM+iUGUEk1WhktBozqeaVigj4JT8qKg6NyY+FkDAsdHblBRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jLzMlqaw;
	arc=none smtp.remote-ip=209.85.221.71
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com [209.85.221.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 971B6606A330
	for <kvm@vger.kernel.org>; Wed,  2 Dec 2026 22:22:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 971B6606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jLzMlqaw
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4925ef75fc4so8414332f8f.1
        for <kvm@vger.kernel.org>; Wed, 02 Dec 2026 14:22:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796250168; x=1796854968; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=myldf61y7RJwSxRFVaDN/H6DBgJO9zlYrAoK4GEQdQc=;
        b=jLzMlqawrM6mcUvDI4zQ63gHw5KixxgGi1miYeALetDQa7ZElO0Y4UajH9NCzUfdYy
         UqFtDSSTzisu4bgVUNUv5W7a8zdkWBRZfrQQ/HoZUQACCY9Kf4r3qgJq8ywInqbFl8wa
         nIkChV3dLjacBxLNcesxmOxVOy0OF2xAQxS+xVCFgtSU+d2b553lE8RmQqNCairzi2Fb
         XDOIxj9KPN7nLtsQ6rBOP/b10jAUYzIOaDiun1GGRqj6dU4bLTMyBmYkDhb/Q3SOOM7/
         yNg3DDKBkcz3GpwU0NyjcgteUOMw8wFswRcriRKfyoEbrwnAx2y3tqB3j2f2atFGupC0
         zm4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796250168; x=1796854968;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=myldf61y7RJwSxRFVaDN/H6DBgJO9zlYrAoK4GEQdQc=;
        b=SEdtM2xdt92xlsFBtH9e4c71xSoG9wXDKjUSDjhoMEhBZTVpgHFleO0p7KmiMjUUts
         kt9pFbLVRZTOOkHWQht5Rm6lsus8O4RvqKojvcUafhXlLtmyUVZ/6UlIlBPmYpIehOgH
         Xur8mebzRpKHVvUl3fmAfzp4e3SFVtCnIxh87U7oSwt9FuynjCWxMzxA73YBSRIcZ18F
         sJNlbLoXsgWYZXxri1rlnUcYNEhQax1jO7klmL85DwWjh0t0khgXTnjXZAkjnEwM8/FB
         SDxB2Vp53IFU/6JaTBoTwtfOziIs4a0FHppg82rI5Iq0CjxJ0WDg4j4zJapZg2CqpMfD
         3wqA==
X-Forwarded-Encrypted: i=1; AL+hErEOGjVxGMUyCA+OM0R6AKErxlHv3nUXlCnPeyEeinklqZQcECu+GA31vx21ass85qKpq8E=@vger.kernel.org
X-Gm-Message-State: APuU4Z8fkp1acABAiQv7a2VnfkrxmP82BfO7w04M5vHEDbJVFxappzBz
	B0VGBVG74YAgBKlfnJ1L+9KyoiwBUtBUhZiy3DxFJEbuC8Ca177J8q5W/7qHmL7Knqx1Q/YFcy/
	id+WV7LCm1se+kae9MQ==
X-Received: from wrmt15.prod.google.com ([2002:adf:e44f:0:b0:4a3:da3d:b9a6])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6000:1841:b0:48e:6f76:de9d with SMTP id ffacd0b85a97d-4abb4c7ac1dmr95714269f8f.46.1796250167516;
 Wed, 02 Dec 2026 14:22:47 -0800 (PST)
Date: Wed,  2 Dec 2026 22:22:46 +0000
In-Reply-To: <20261127224928.1511382-3-xinmengs@nvidia.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261127224928.1511382-1-xinmengs@nvidia.com> <20261127224928.1511382-3-xinmengs@nvidia.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202222246.1094722-1-aliceryhl@google.com>
Subject: Re: [PATCH v4 2/5] rust: mm: add VmaRef::size() and VmaRef::pgoff()
From: Alice Ryhl <aliceryhl@google.com>
To: Simon Song <xinmengs@nvidia.com>
Cc: Alice Ryhl <aliceryhl@google.com>, dakr@kernel.org, acourbot@nvidia.com, 
	kvm@vger.kernel.org, rust-for-linux@vger.kernel.org, nova-gpu@lists.linux.dev, 
	linux-pci@vger.kernel.org, alex@shazbot.org, jgg@nvidia.com, 
	yishaih@nvidia.com, skolothumtho@nvidia.com, kevin.tian@intel.com, 
	airlied@gmail.com, simona@ffwll.ch, ojeda@kernel.org, alex.gaynor@gmail.com, 
	boqun.feng@gmail.com, gary@garyguo.net, bjorn3_gh@protonmail.com, 
	lossin@kernel.org, a.hindborg@kernel.org, tmgross@umich.edu, 
	jhubbard@nvidia.com, ecourtney@nvidia.com, cjia@nvidia.com, smitra@nvidia.com, 
	kjaju@nvidia.com, alkumar@nvidia.com, ankita@nvidia.com, aniketa@nvidia.com, 
	kwankhede@nvidia.com, targupta@nvidia.com, linux-kernel@vger.kernel.org, 
	zhiwang@kernel.org, zhiw@nvidia.com, boqun@kernel.org, 
	daniel.almeida@collabora.com, tamird@kernel.org, work@onurozkan.dev, 
	jgg@ziepe.ca, bhelgaas@google.com, kwilczynski@kernel.org, 
	dri-devel@lists.freedesktop.org, peter@colberg.org, 
	"Liam R. Howlett" <liam@infradead.org>, linux-mm@kvack.org, Lorenzo Stoakes <ljs@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Fri, Nov 27, 2026 at 02:49:14PM -0800, Simon Song wrote:
> The forthcoming VFIO PCI abstraction needs VMA page offsets and byte
> lengths for mapping bounds checks. Keeping these queries on VmaRef
> confines unsafe field access to the MM abstraction and avoids repeated
> length calculations in callers.
>
> Suggested-by: Danilo Krummrich <dakr@kernel.org>
> Signed-off-by: Simon Song <xinmengs@nvidia.com>

Looks good to me!

Acked-by: Alice Ryhl <aliceryhl@google.com>

Alice
