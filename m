Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797018874;
	b=Eh41NVJl+B9jAwKpgT7sTUGL9yo0cdibswbqxSlZiLywekn42TIdcJLn6m3HBeHOC2DE
	 jW0l5JUWOuSstR/k3tHg3wZtUpfQhTkPRwQUb2yB91JCzVeMRozpEJ8ZE3IjFQ/PTJb2n
	 Pd127sq5gy/ClpjjZdxkjGUriw3AzVTEBpuL+BWt1/wQDPQnCiFk25xWevOLHXUbj4nuf
	 DA/p5bRQi1lB3Yj6hYR7rqP5l6Ei3jgocoz9WdQtgdeByfXVqYRrfKvy9jZK3McNZVmlX
	 w0lUIpft4Jnwc/C2Be9mzVEmY3lNFJIhVkqtD1cn9X/O/BgZfXCOqDBwCPNgdbI1QOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797018874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=OppkNxTHK9wWwPGwEVqxUzs9m1QV6eMXdsHGXC85Lig=;
	b=NDzz/wFqAmJEfJu9aFKSUYvFcX9q4eESHkFMec3++53JrzhdZH7/YoILT/UEq02/ENTe
	 EDeiGdq0bdW9vJWa3yszY+Fd0Y0cGrh1gB3JqMDg34lVP8iM6YvlUOe66TxLekLj2uGgH
	 UJ0YSJhzqfsRS/0meXXMLtABsBu1UImNVaDmshdc81PL6KFvKSHqHyUd6UaFWIN7VWFq4
	 ZagiW1PxO1mWdBJpXUa8bAtvgBWZKbhGieGhIpl0NQIQ0UKlT1K5frXbQVtqt/dDbnkk/
	 edVkFE08a1Nyu+NDX5CPwdnwYL5+1icXSdeMfYrGdvmBdTxvOh7IL08iS5GjB5KleUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=XR9zi6Nf;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7670B606A32D
	for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 19:54:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7670B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=XR9zi6Nf
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-55bd96affd2so11211941cf.1
        for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 11:54:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1797018873; x=1797623673; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OppkNxTHK9wWwPGwEVqxUzs9m1QV6eMXdsHGXC85Lig=;
        b=XR9zi6NfJHVIecluG18qq09B7rXByJvwwODD1qgJOj6k0/lU17XPLo0v7oeZqJjYK/
         2QQDBTccRR5VCjVyS8SpLJC6L55vyyDCCXFfrld4FyKzlgAgwRbAeugu6y6wy77/Sf+K
         dFZ3q7qfj626dnIW2itEf5x47XUebyCt6O/IuG9RNZPUgTi2YYzeim+Wyj5mStH0/pzG
         MM46fOiFuS3iFg7ZacYC5yLYrbNt6pvO4PlKmh8/4JWd13iy3J+LR7JXAcRLvLqVY9dZ
         waKZc4z+N/gi6RLRSLMx9l2P9IAyyUZ7m4zVNxSDvo+G3MxWcmASdqA+Jq1o9taPEGiI
         1Ohg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797018873; x=1797623673;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OppkNxTHK9wWwPGwEVqxUzs9m1QV6eMXdsHGXC85Lig=;
        b=iHYvyp7LwibXT+uvsRQzQ62SyYC7qZQ3STlmzS8YdbuKGQ8k7TP85qKOTgFo6fjToQ
         fy33JFcEAV5ZQF9xk+NH0eGVXYmqeWx4U2pEBXL7wdX/jQUCoX5FuEl+HQEL/x+lj1QV
         hXIziyFSpmX/uXGqUot6ccAbExWu21NytQ5mdygA4Y0KQkuQ6axJnK+UN9VGYyeazsX7
         lBeDVYcWZZNiyVyEUAqAXPem9shInHoVYlB5+HxGzabbQtgJ09RpyN4WSW7uiTLkhSnu
         mznH+S7Ot+fdCeK20qh9ey4WwbfEHtwvEAsWMKGRkzCbiSQ2LfeHuJNn/+Z9KvLV6/0Q
         HLmQ==
X-Forwarded-Encrypted: i=1; AL+hErEOinG7xn7XsTbGrQZ/CtrZMqzH9+q4WEQDPydEWHNOAiyM8yoyfP2s+ceKusw9NDJH39g=@vger.kernel.org
X-Gm-Message-State: APuU4Z+GywekLp7ZxC+CsE3WDB8OR3FIRntWcS+H5ijon0r6rS59Mn2i
	lzu4fzsybb2Kx8fJYS28CpNENxTL0t7GQ4TZSyvTwpb70ERBswkSege3xB+2zrzNNZE=
X-Gm-Gg: AZFdTZdU4GG2G6WvSkMcEU7VJJAq+eZeIiRW+iC6YNjZBLXAVOqJCKbVJdn8dFn3yMQ
	zjIxupUb00H6zL5EJuXVGDJFhsJsX+BuNmYl3tVqBHANOSKG6O0rCbXY+IwBLkarEysM2ReX3gy
	bfNEfguCyIOiOT23QYvXsgJnBT3eVdvheArcIGPxSNdu18otOHKMe65Aws1mj5H0CXGrrw4aZl+
	KAMvsSFk/rc+P+gULl+fbhnQkZLgivS1dF4a34UrJqhADKTgMzsQqOGKGT+RlOgz7L5FiMe0Exa
	p+T/gPCc7jvbxGeWQMlGNzfIwwOIW3WfbNiLunO1nm7/d160Eik80xlTuNHhANH0dKFNij3uVF2
	nZQtJUetGF2Hy6/tqhDn/6f3GuoWoVV8PpZtfPtHJmdOASefHvcVmJzsGvc4phvTmg4d0Sd/ZIw
	wOn7SJkxKaOQCiIOn4pNi5+JpfStWKaCVykL3Zsgwo+0Tp1W8y9UwcwF79L0VrGIIiZqzBQClkG
	nw4935iPXsmOk8pycScFOqM60DIqgzxNAqxjSeyQMpt0AI+l22jdan5pPDzv8V/Qdb8jsLNSr2M
	0dnpbPFF05UjIND+mMJpHC9wvslj1AgcRnhxxHQKKs17bCK4YPj9nS6z5ZNe1LeAyHsR6MMj1+X
	Xo2WH8CSjn/rMonbatfc9KljzLSfxtN4Xdhd4DVHbTt/fEzvHcvM3
X-Received: by 2002:a05:622a:1ba6:b0:536:5880:18d4 with SMTP id d75a77b69052e-55ea6ccfee4mr3287051cf.11.1797018873324;
        Fri, 11 Dec 2026 11:54:33 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e9a7b0f54sm24257561cf.28.2026.12.11.11.54.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 11:54:32 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xc6hM-0000000DWxQ-0byW;
	Fri, 11 Dec 2026 15:54:32 -0400
Date: Fri, 11 Dec 2026 15:54:32 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Alexey Kardashevskiy <aik@amd.com>
Cc: x86@kernel.org, linux-kernel@vger.kernel.org, kvm@vger.kernel.org,
	linux-security-module@vger.kernel.org, linux-crypto@vger.kernel.org,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Lukas Wunner <lukas@wunner.de>, Jiri Pirko <jiri@resnulli.us>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Ashish Kalra <ashish.kalra@amd.com>,
	"Steven Rostedt (VMware)" <rostedt@goodmis.org>,
	Jonathan Corbet <corbet@lwn.net>, Jakub Kicinski <kuba@kernel.org>,
	Vincent Donnefort <vdonnefort@google.com>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Tycho Andersen (AMD)" <tycho@kernel.org>,
	Ard Biesheuvel <ardb@kernel.org>,
	Eric Biggers <ebiggers@kernel.org>,
	Michael Roth <michael.roth@amd.com>,
	Liam Merwick <liam.merwick@oracle.com>,
	Pavan Kumar Paluri <papaluri@amd.com>,
	Joerg Roedel <jroedel@suse.de>,
	"Pratik R. Sampat" <prsampat@amd.com>, linux-coco@lists.linux.dev,
	Santosh Shukla <santosh.shukla@amd.com>,
	Scott Soule Cheloha <scott.cheloha@amd.com>,
	Ackerley Tng <ackerleytng@google.com>,
	Fuad Tabba <tabba@google.com>, Xu Yilun <yilun.xu@linux.intel.com>,
	aik@ozlabs.ru
Subject: Re: [PATCH kernel 1/4] crypto/ccp/tio: Keep the SEV-TIO host state
 in the TSM device driver data
Message-ID: <20261211195432.GH2497031@ziepe.ca>
References: <20261211103813.3880585-1-aik@amd.com>
 <20261211103813.3880585-2-aik@amd.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211103813.3880585-2-aik@amd.com>

On Fri, Dec 11, 2026 at 09:38:10PM +1100, Alexey Kardashevskiy wrote:
> @@ -369,6 +391,13 @@ void sev_tsm_init_locked(struct sev_device *sev, void *tio_status_page)
>  
>  	memcpy(t, tio_status_page, sizeof(*t));
>  
> +	/*
> +	 * tsm_register() creates and exposes the TSM device, so it is not possible to have
> +	 * the driver data set before the device is visible. Until it is set, dsm_probe()
> +	 * refuses to connect devices.
> +	 */
> +	dev_set_drvdata(&tsmdev->dev, host);

That's because this is an anti-pattern for building a subsystem :\

The driver should own the memory that encloses the subsystems struct,
and everything should have a container_of relationship so this doesn't
end in troubles like this where the lifetimes don't make sense.

It is probably easier to fix that after this patch but <SIGH>

Jason
