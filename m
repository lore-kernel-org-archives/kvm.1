Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798220865;
	b=gYybLkmFw03x2DPLrmphhyJfYuEwnDMJPXYfgSUFVWF9nFYrcdpNbR8WAcH7PYiK9kOA
	 DzolykZ4VHJuh708ltaBzhsdgQWI5RVCcAgXQbitxI5BELG7yvq9XvlSSiaIaqiAyZcZY
	 OVeMBqiI8ssYSR6s4rMhaigMY8z7+N9+rnz1gXGZ4q2Awwoacx7YssRN8iliAW6aQJNlu
	 LbZuU9LTthMD379stayWUj2T5QpiJrX6GwDyS7YrNdlNtti3+XELqbzxr696VNalDgIxD
	 9++TkZP8tynBgRub2ihaJccxsa954sm8TRDNP3YATUlqxJwwvPRVeAYF3aDauQuoffg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798220865;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=UFoZlu2WK1tB+dAmzEGneaDgeZXSLjd+jvUNJB2A1mQ=;
	b=i/HVt7vSCKOEBVGTPeYtVI9G8QGYhRZAmmoz3drDWEVdVQWEqxpXfFbKGFsK1QgT/31j
	 /gG0CN+KT9Ub5JS/fGMlGSncoA6XVzARuDM80liO2kAgc4tL3ILoG0/HQOhjWS78ay7SE
	 2ftiOAFA9xO78BJTRF91ZpQhA/gNGbXfyPhMxCWUw6VaZuWkk+mbXqcJMfL46RMdg3fT+
	 xQqTgCntA8fn9GGJknTpS+EcmTYgi0mqFEPBSdeg1lH5AqL6pPWSvspSqoGBOjMtmFZRT
	 I3n6hW5wuG0V2NncfeBvtk2bqkNFRb7lg5bgDh32FD21IDXFDS1wp9medmo94Y5Ewgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TWCkvm5u;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=CkzQw2ri;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 137C9606A321
	for <kvm@vger.kernel.org>; Fri, 25 Dec 2026 17:47:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 137C9606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TWCkvm5u;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=CkzQw2ri
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798220863;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=UFoZlu2WK1tB+dAmzEGneaDgeZXSLjd+jvUNJB2A1mQ=;
	b=TWCkvm5u80Fw3A7DlU1n3tLfhV6oCl0DeHZBo0XsjgTRayLaBPQ5mVGIN8awIz3eFBX5cw
	Omg0QhRXl8Iasg+RerCZgvp7EojEP4hj0TsPoXl/UimiReFA24flqKlkXmMRgQqze/FeJo
	p+X59A3jpruEFZVnwyw1VGeZn9t52Xk=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-517-pnIFXIK6Ne6ZxZuFwFBZVw-1; Fri, 25 Dec 2026 17:47:41 +0000
X-MC-Unique: pnIFXIK6Ne6ZxZuFwFBZVw-1
X-Mimecast-MFC-AGG-ID: pnIFXIK6Ne6ZxZuFwFBZVw_1798220860
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4efa931300eso3128979f8f.3
        for <kvm@vger.kernel.org>; Fri, 25 Dec 2026 09:47:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798220860; x=1798825660; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UFoZlu2WK1tB+dAmzEGneaDgeZXSLjd+jvUNJB2A1mQ=;
        b=CkzQw2riydqXhnedi1geVUzyFQmN3Nq/9dJ6ldwOx3QCATp25uxDyWLHhddYLpBLnh
         6fDcSgA+UPR7LfiLFWJsf7sfVLoABX4+tomWOa9zWSrSHoIXp1hyPGeg1KS20A7pS79I
         f3XW8gNXpyn1LMtrgdzFKEgCLvUsN0p6mYkUol5HV/HC0gMk55RrM5lGC7cOoifTKRod
         xaqgVtLGL0LDuJThupvfTz5WHGsCQ+P2ckUNIpbjRRluKi7921FBvB7gVWn/WipwlXyu
         kZxHnrAXtCO5CE95SesOZPbE8VTz3KjNkTGvU9qT/HxBBg+eP0UdAhj82oVrQ0bOLnH2
         ZDDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798220860; x=1798825660;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UFoZlu2WK1tB+dAmzEGneaDgeZXSLjd+jvUNJB2A1mQ=;
        b=sJOMrajQvFmzBo4CcXNCKjM8oWe/OvuTdG1zL35KjGAvnEvgSPK3z5nYc54co5uy+B
         yQRcA5JdFcrOrYKMJLWabX1nVCy6mVMvN9IpKNbG7KVKRfDT80b5bjCQkYjoESEpuyhV
         ZsSdoNBQmrV3keGrfQxQtdxwa6cuNrBadQqZRr16GRDAxFGpiuyixSpNnOJwzDs3AZr+
         e6vPTY55Njks/yHFAMwxCveR+3amj3GTUMYAVu5VwkfNUg5Wct1sYu1OIl/sHz/a5xUF
         7wjhvrE7Z6h033lzeO+s44Ar6V+REgpF+zFuQKC31JYYVR+gmGW88n1uEPoSc/R9ZO96
         fMWw==
X-Forwarded-Encrypted: i=1; AL+hErGtwdegMl6XAZSjfWKiUr8F+WQDgJRrN1ti6+Zxhk5dGX3PZ0W/b4P0Ra1dBm2DqwfNRUI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBNpIhEa45uBMQfTozb1aIN2TRcoshwry51fNUc7+j3GqIZS6f
	nv81Ea7fWztk6Ns5q/sDmdM6D3rFKKWEzIuMXO5agpvHab6zNYBetkM3nZEDN+C6fpEYdAlyjld
	tC6s1XRp//nCfzQezvFkibDoaLtG3hqiFScwKl68NI0EotdcTfEouIhoA3aFnQQ==
X-Gm-Gg: AZFdTZd9Xg7Ku4XDLuI5sa0B+PfJAjH5F8/xCE7k3nHI8eJ2F0QAl1vZ7yJlhQjspRi
	hgM37bE6UtbIOruNKzFGq3KU+TnOzw+GKqsq85+SCJj9zgoTHWYQaLAgj65X98t9zg4eAkbZEdr
	XeVOgc1goONrOgLbxq/Zv7EDxTrlRnPWsfiBrhlQdFsxu4u7EkBS+QyZibZ+N/ZoXu8dKbqNf3m
	f4F6TETE+kqmpnLUWcjIySiDTpra7jBJGYRp0dzTgVO8Okn/EFWN7lKa6lMWJJ88kn0XYOxHvtJ
	j3jvZRcRkFVvmWzc867mYSJYC8Y5wK11NM+BLNimeV2qPsJBx1+Mkc69OA4bcZb3gq50D2ReHvT
	Hn0r93aU1o07wHzGZZYScGuo1w+jjqluGMk4a5qmJZjJ11rngqQpV
X-Received: by 2002:a05:600c:c83:b0:4bd:b4af:d1ff with SMTP id 5b1f17b1804b1-4bdcf80d0d7mr210802295e9.0.1798220859702;
        Fri, 25 Dec 2026 09:47:39 -0800 (PST)
X-Received: by 2002:a05:600c:c83:b0:4bd:b4af:d1ff with SMTP id 5b1f17b1804b1-4bdcf80d0d7mr210802065e9.0.1798220859136;
        Fri, 25 Dec 2026 09:47:39 -0800 (PST)
Received: from redhat.com ([2a06:c701:73c6:e00:1dd0:965:e0bb:2f43])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm483104985e9.14.2026.12.25.09.47.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:47:38 -0800 (PST)
Date: Fri, 25 Dec 2026 12:47:34 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Andrew Stellman <bugs@stellman-greene.com>
Cc: Jason Wang <jasowangio@gmail.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Stjepan Poljak <stjepan.poljak@gmail.com>, kvm@vger.kernel.org,
	virtualization@lists.linux.dev, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] vhost: reject NEXT on indirect descriptors
Message-ID: <20261225124441-mutt-send-email-mst@kernel.org>
References: <20261225170133.6282-1-bugs@stellman-greene.com>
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
In-Reply-To: <20261225170133.6282-1-bugs@stellman-greene.com>

On Fri, Dec 25, 2026 at 12:01:33PM -0500, Andrew Stellman wrote:
> From: Andrew Stellman <astellman@stellman-greene.com>
> 
> vhost_get_vq_desc_n() follows NEXT on an indirect descriptor, so a guest
> can chain up to vq->num indirect tables with a large len, and
> get_indirect() translates each whole table.


and then what?

>  Fail the chain if a
> descriptor has both INDIRECT and NEXT.  vhost used to accept such chains.

so what?

> The issue

what is the issue?

> was found by Claude Opus 5.5 and Claude Sonnet 5.5 running
> Quality Playbook, an LLM-driven code review tool:
> https://github.com/andrewstellman/quality-playbook
> The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
> OpenAI GPT-6 (Codex) and Claude Sonnet 5.6; I reviewed both of them.


given you reviewed it presumably you know what is the issue? pls describe it.

> Fixes: 3a4d5c94e959 ("vhost_net: a kernel-level virtio server")
> Suggested-by: Stjepan Poljak <stjepan.poljak@gmail.com>
> Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
> ---
> v2: reject INDIRECT|NEXT, as Stjepan Poljak and the Sashiko review
> suggested, since v1's entry count could be bypassed.
> 
> Tested on mainline a3e4404bbb72 (arm64 QEMU, KASAN, preempt=none): a
> 32768-descriptor INDIRECT|NEXT chain completed before and failed after.

why is that a gain?

> A reproducer is available on request.

reproducer of what?

> v1: https://lore.kernel.org/r/20261211142516.94046-1-bugs@stellman-greene.com
> 
>  drivers/vhost/vhost.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
> index a00151932e4e..bf2f0e8e155f 100644
> --- a/drivers/vhost/vhost.c
> +++ b/drivers/vhost/vhost.c
> @@ -3012,6 +3012,10 @@ int vhost_get_vq_desc_n(struct vhost_virtqueue *vq,
>  			return -EFAULT;
>  		}
>  		if (desc.flags & cpu_to_vhost16(vq, VRING_DESC_F_INDIRECT)) {
> +			if (unlikely(desc.flags & cpu_to_vhost16(vq, VRING_DESC_F_NEXT))) {
> +				vq_err(vq, "Indirect descriptor has NEXT flag: idx %d\n", i);
> +				return -EINVAL;
> +			}
>  			ret = get_indirect(vq, iov, iov_size,
>  					   out_num, in_num,
>  					   log, log_num, &desc);
> -- 
> 2.53.0
> 
