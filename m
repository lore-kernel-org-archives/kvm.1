Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797948983;
	b=ITgYFoYlru9z7QjLmML3BTLET3GCzwkyoMSU1o5qT12hc3oajL7xm3HDdaPRseIlrNAK
	 Fr+aRyoEtgDsv+W0LRMaPUpf1nhepXBpxzg1k5dUVxHh7Qsoyvq8ca+dogYB5dgVTzvGE
	 qUiBDdWWmBxhgVEx2kRgCl6fO2hU0G3OU1KjBcaGbxZ2ThLlypsg2JERBJ3kmUbN4s0ng
	 MNyfWQ5ByBUhfLVQT33mQh/FNPxVZDyCuM91knl+sWS8HrxOzd5zl3ac8OI3j1EKyYqeY
	 nIFNOuzFsr9W73uFRsJpD5SJo+j6K47CsHiHy5eegd+1a6GkCtnoPhzkd3xNJWqmItw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797948983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:Date:Message-ID:References;
	bh=d2CpRitvbJ5G6isJPggLVMmdrw7KRXx2fh807Uls4WU=;
	b=lih0RoYT0r9KAWJpClRyOCUnz1H5GMKcAe5PFO7OIk+1wNw7sWUjxBDQ3t7j8RQ0Bsw3
	 127oQBoAMSxI6u8ZIHgjAhhhcyy36Wo7/GSPUO8Eiam4EHWHO/GPsH9LK8VdALcl9DS7E
	 ooQHFoMpePZIv5gtNcGNCk84pS8Gixg+24q6Iyh9IKBlo+nse3zLxFO1RReX7xDWfVKls
	 AApxbn+r4FjMEmUfNP39e00ZufLyD/YXDbeGDn6rhoR2R93POJnuLuB2jJk9M3jNXTlXR
	 /6zuYHcw+UeJZDswlyWjzg8/t6RsTyUcealZi0AD4Cke7HHyoSIgYpqdnGgGdOIrigA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oAsYgvzk;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9ED6606A33C
	for <kvm@vger.kernel.org>; Tue, 22 Dec 2026 14:16:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9ED6606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oAsYgvzk
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-387486ad5abso1570402eec.0
        for <kvm@vger.kernel.org>; Tue, 22 Dec 2026 06:16:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797948982; x=1798553782; darn=vger.kernel.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=d2CpRitvbJ5G6isJPggLVMmdrw7KRXx2fh807Uls4WU=;
        b=oAsYgvzkgYTUUc0n7HPpVvAJoD/8H2SsuZpfe6nPlXp8G4MlwYuhwR9/p+NX0GdM9O
         cLlIUJqBKEcXy2w8R338ep+4rdo9ULjmVMuWemvcdPVWmPziQSuLjX7ZAiP9PDpTPnFh
         lcl8x+AV3jnN7cGi/7Unb6EvYD1fwGKQnVGH0F94avGvKDXLwJJiuswz4cQ8bHTw0YEf
         noiVklfNoQ8Ewkm+pNAkrP4ynlES+qmGHIOglVNFqaaJ69z9qVrs4VitVoQyaPdvBcOZ
         EgCu2vN44FNrJpMzlbiZOTrelTFcbu+CexLyc5NNPwVfLfDj/BR/QdJQnYCiWTFkMwR/
         e96w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797948982; x=1798553782;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d2CpRitvbJ5G6isJPggLVMmdrw7KRXx2fh807Uls4WU=;
        b=Af1mBTAOin03P7IpSK8/fkONlKPFTyb5WuNGue/5oG3JtcSXezmSdz1dMcYiKZMdWj
         j1TFZbYeRlQrPaWvbinO26jVJFg828Q2xsZ5bUYP4c9ErKoK0ZJVUN82XEBpSBoliYYc
         OcdNruJ4eXeS45airzK5eP5laRp3gHnuEWe5Ffncf+/ckX1JqG9jhbORvjZsptyE1Bkp
         HhERbqp12LonwlUO8jennNXXyrz6cUWf8aA6NkxYA3WtKKc7/fGv10oiH6ItzJkUqren
         eW7kuqqQOFTw139BzVpfCVKFF18+ldjmITIfVWlM3aZL6LaXWMRZ/nk27UAcNCWy8yy+
         neJw==
X-Forwarded-Encrypted: i=1; AL+hErGmxAGslyMwPV/MbL55zLYiUIs00uRUyc+O5DWcraehEz9vT6h9z/3nsAq1ZsFPChkwYJo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfqMPM9w8clRSrLL/7mAsRrpNfMpTz6UgZMGG1V6gc1ZIOJg2k
	taid7n0FDLldZnNnkSy8ygJE4EfHh7WPSQkobN6Ezf3jFGm0fW0OeLtz
X-Gm-Gg: AZFdTZdoTOgCVdKUQKIF/2B9CJRni+giM0QM/EXQibG30QJZvPhaxXGqfgwTcVHVoDI
	Kv1bfGx/DCakI1OFvHuwnilfAffwcFc3P7V5D75ITnvBtqODPprnBLRdxg+G2rvnoiLKNhKOjZ6
	NC99Z+4w6eEIfaQgsNGp76q8TCJ7sxTrJkSZ05/ffUr8/Ll9enYEFd/tehdo7rgk8CHKPZy8maX
	wtfvbUfdM58xUqL8wYStmvTA1XJ/D8WGCyqKSZTTtGgh+r86IO27gYTSK/ywKTv2VMkOg2YjsCn
	k7bjjdZWTgogVRQeOX2WFa0AXUlvAY16iXDLwbHe84cghRttTUrH8WFPn5ZLe64yxnC3GmAx+Y5
	F03dx1sRHoyJu+OhP47mqQXaIBt+dzBTOqPp3DfMeS0PX0NJnXjnsMfiw/77pkybGSlkl+0iEws
	9ueKHLdAXALiEam3APh8/Ymuo1hhVSuYAezp89UJBXj+OAUQyu/YqyZ60lX09qH6DbdXKIzukoc
	0z9nU7Mdgob559IxGLjIdyJnyyfk23jh+6nnucu9OJYevW9XmorCLVQdezTPTDXQ61nPW/KHmMU
	VNFTh+9ggZzXhUNxF7yTUngY/y6SHeWktqoIUVeqdBVzJQR0
X-Received: by 2002:a05:7300:504:b0:38a:b962:e61a with SMTP id 5a478bee46e88-38b180cde8fmr2933271eec.4.1797948981693;
        Tue, 22 Dec 2026 06:16:21 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm33666206c88.7.2026.12.22.06.16.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:16:21 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: Alex Williamson <alex@shazbot.org>, Narayana Murty N <nnmlinux@linux.ibm.com>
Cc: David Matlack <dmatlack@google.com>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, Vipin Sharma <vipinsh@google.com>, Raghavendra Rao Ananta <rananta@google.com>, Alex Mastro <amastro@fb.com>, Sean Christopherson <seanjc@google.com>, Jason Gunthorpe <jgg@ziepe.ca>, Rubin Du <rubind@nvidia.com>, Josh Hilke <jrhilke@google.com>, Shivaprasad G Bhat <sbhat@linux.ibm.com>, Harsh Prateek Bora <harshpb@linux.ibm.com>, kvm@vger.kernel.org, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, llvm@lists.linux.dev, linuxppc-dev@lists.ozlabs.org, alex@shazbot.org, Madhavan Srinivasan <maddy@linux.ibm.com>
Subject: Re: [PATCH 00/15] vfio: selftests: Add 64-bit PowerPC and sPAPR TCE v2 IOMMU support
In-Reply-To: <20261221080635.07eba344@shazbot.org>
Date: Tue, 22 Dec 2026 19:36:03 +0530
Message-ID: <jyl1csvo.ritesh.list@gmail.com>
References: <20261221143109.90438-1-nnmlinux@linux.ibm.com> <20261221080635.07eba344@shazbot.org>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list

Alex Williamson <alex@shazbot.org> writes:

> we can't even
> get SPAPR support for patches proposed on list[1][2].

> [1]https://lore.kernel.org/all/20261204102826.6541bfc6@shazbot.org/
> [2]https://lore.kernel.org/all/20261204101403.6ab8973b@shazbot.org/

Hi Alex,

These must have fallen through the cracks due to work related travels
during 1st week of December and then working through several other fixes
and patches to get in shape before v7.5 merge window.

Will get to those soon! Thanks for bringing it up.

-ritesh

