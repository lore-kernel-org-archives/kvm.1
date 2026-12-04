Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796426669;
	b=SGeH8lRP/Eh3jCC/vXBeUeZo5j7z7S1GcXnm4u2qEJyyZVUBOiO/C++4a9EdJFcCpnzI
	 fCad9Phwq1WM2rf+TMlpubhs0dcXrDo59Z8+a80JZUzVM9t6aikWQ+ekMnszVJkRJocQw
	 0Jaluh4jwe2Sa56iLe045EZolZgCw7PH5OjAvWzG1YrbvLvyBkzTntJRIEO51VakttJSa
	 UiD3iACWgeV3LIB+jzEuHjbQSQB4QRoKcSdMNEfPX7zy5rUP6HJwAA8npMktWaGnGb5Sn
	 6POo8s4jH0Xf6FQ77gdqzVmMO/nrmFrZlMULmt9jVYAHEAK/nRfaf5XnBGk6FHf9vBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796426669;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=VpSKLSjstA72s93Fq+tHaLp5by/keCqd4qOsA5apLgI=;
	b=P9ibX6WbRTQxDwv3A4ozEaeeRWw3CVCEGOVP3BW70kdkNPMr34+TDL/rYhIYmy8xyQqD
	 Y3u2yFe+txplW+x7EzFzvonz+NJ1bstrp4p+Lwmc77HkF50FYZvXjZUqrH+WP4u/MLoy3
	 PHuYSJ4ToBeEkOvMADxG359dqEJt9VdpzWPGZ53SvX1+4gD0PmGnk6alsJdJ7XzJXdnFs
	 fGVWRCqpu7lh6H+ApD0h2gJxdAi1uL4bT+l2lSH1U8YfErFCdrssjjBtSqgCijvJ/zurG
	 J3SteDGklCcj7/UCaOUNw3sLK5YyZjLnDPAv+ndfnqKu2jIRQx9hVbu1GJsO+lxYo1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="bJcf/cEg";
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33C65606A32D
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 23:24:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33C65606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bJcf/cEg
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f048476ab9so12237675ad.0
        for <kvm@vger.kernel.org>; Fri, 04 Dec 2026 15:24:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796426668; x=1797031468; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VpSKLSjstA72s93Fq+tHaLp5by/keCqd4qOsA5apLgI=;
        b=bJcf/cEgQOkyEhuBxJBol/CS1vgFYLNDqJdVdBhbYawRHEip41KEcth0WDKX32my/T
         4UCOh4Hc+kuR34FVzwiTQ5HeTMaRPIxG7H3+UHRAhiCwVtGKB++G5h+zMT8LZ9u0BnZp
         3WdTW1A9zg9W5hJm3/YBVKYyUn6VujY+z7hEXMy0P0jHDTKuEU8JwgGLVFFTJEnAW9YN
         hThrudRLr49iMPgU+e2ck7E0XynqsxIqSL/ckgn0mF7RkLPChNLCTU/rHMA++VAw1qwD
         JEERD5SzseD7Q3qGnI82qkCh3DUgr3J+dFDLU1vQM0Qf97TNPEZRbaqzUosIa70oyhgU
         QiJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796426668; x=1797031468;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VpSKLSjstA72s93Fq+tHaLp5by/keCqd4qOsA5apLgI=;
        b=KlwtvseOB10084KT51dKs5I6830+4xm+oRfK9R330dJIAgsB3IbKRtatpWHa7fygwn
         dunyLaGK9Ai5N1Z2S8PHan1hoz7V71T0vPgUos/G8GW2RE81JzicL1JAeFriywr8N2DL
         73lVrxxkmTFSy/o7PQtMb+RcOdDwYFRPe9CYiH+yOoOIynoUarFiZnWFQjOcKD/O2XSG
         fZfrEmArS+lN5f61nsBBoI4ruGYSjRtqnfPXFLkYjwGxh/QgmqyDn1QfA90XV5SBShzA
         hmxyrI+Kt96BwjHXB2RKyzD2QXdvGhAJMfNylCYC7X47g81YdwkzD1WXb7+mhmzLbVhl
         XzKg==
X-Forwarded-Encrypted: i=1; AL+hErGUXIJGl9Dce+GGngc3K03gRK/3BjlP71LI45OLn4XPA0oOelhu7rpVNVjtROUY6EPV4FQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4tmgT+a96A8jQyUT66cShCx4DJ723TE6fJ/NZNptjLfm8dsKn
	GGV6k3vlEcEBx6WEN4GtMkarM139kjx5GqcqTLXUNFP8YgNwlG5rKreZvQgQ7RVGQQ==
X-Gm-Gg: AZFdTZd/akCoLytv/m7mi6x9CUUv77COD0HpoQA2GXPt5QGcMpwO9MY+yws9fqCHEYB
	PcIbuA0ez2IxdyLArXAyzHfjvM4jqloKkcidr2qGO1Hecx92HH1NnK1fgUmApyR++v3cFSkHV+d
	7N+7JMuhAC3jRMnWY3zCzpUEZODJZQus5cxS516CC+4xfBsYCc5T+62UhKMOfTm4W9ZjUQ3bY3I
	2iluYlyW1ZEq2vW2kwQoMReyYd3V9NWn0fv7TekpTOrI1sBQL0rYmu/8ngBkzcX4ill9c82OIjI
	acjDgXkP+DOhkH5Z3t0D+//YbH18tEI/lB/VUyc5AY6BaM4qPQDhN4BegYBtGCE3fQAlP+KhJk9
	6zOmHTzn4ftW7BVDQeo3+N+TI0hHRA21rMYdF94r3AdVNu+CYDVHDCjQNmnZacU/4GFHwvVEy/m
	/Q1ixojpTUsskEmrNeon5d5z3HV8MOLBU0bnLKa5PLWUblyGcqmvq/nyRKEkXOdswlnVDKBZvyH
	IGKrVwppZwZ10i/cHaB9KeFEhbd9w2S0k1u2eWry8z5JeURpHmrLV70XdBka/nOTSaBWsDwi3Lz
	e/BpuGMrb6i9+HJ1Jdj0XlceeJ8k/HYVmoeGGZ6399lsYVwcvF810XgoFpW8OjKy
X-Received: by 2002:a17:90b:5292:b0:3b5:35eb:5e86 with SMTP id 98e67ed59e1d1-3b5e06a4d05mr3114198a91.59.1796426667973;
        Fri, 04 Dec 2026 15:24:27 -0800 (PST)
Received: from localhost (33.79.127.34.bc.googleusercontent.com. [34.127.79.33])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d911casm11870436a91.15.2026.12.04.15.24.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 15:24:27 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 15:24:26 -0800
Message-Id: <DNCC3TQXZQ0V.2FKGV65XWF146@google.com>
Cc: "David Matlack" <dmatlack@google.com>, <kvm@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, "Sean Christopherson" <seanjc@google.com>,
 "Vipin Sharma" <vipinsh@google.com>
Subject: Re: [PATCH v11 0/2] vfio: selftests: Find supported devices for
 testing
From: "David Matlack" <dmatlack@google.com>
To: "Josh Hilke" <jrhilke@google.com>, "Alex Williamson" <alex@shazbot.org>
X-Mailer: aerc 0.21.0
References: <20261203230106.32033-1-jrhilke@google.com>
In-Reply-To: <20261203230106.32033-1-jrhilke@google.com>

On Thu Dec 3, 2026 at 3:01 PM PST, Josh Hilke wrote:
> One last patchset to address a nit from David about verbiage. See
> changelog for details. Thanks Sean and David for the reviews!
>
> Changelog
>
> v10 -> v11:
> - Print "No usable devices found (run without -q for details)" when -q
>   is passed without -a and no usable devices exist, instead of
>   "No devices with a VFIO selftest driver found.".
>
> Josh Hilke (2):
>   vfio: selftests: Require -f in setup.sh to unbind a bound device
>   vfio: selftests: Find devices that have VFIO selftest drivers

Reviewed-by: David Matlack <dmatlack@google.com>
