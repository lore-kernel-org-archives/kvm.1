Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797929349;
	b=tauGbMhbAmWqrkEBBu0yUXiWc9Od3mkS6zkt4h4nj171c2GFZBSd9GvafiGQeO29LBwe
	 7EvGuWUf4HwCoGBZpqcT3JhwWp86I8u/ry2X0f4+EQNJYSKdCXWzsf29l7DPy0UgGRGIi
	 0gbFCOxhHZ5QGYbmrjlP4+khwYa4ybwqjDtGI+LksNF+tyHpRtrmsK2WAXXug48TcOJFn
	 9kdLmx2sGOgdjTB5W4yOz5nm+17/gA1ppgcZ7BAdP7Dn3nRH7yYciFGztlGD99IcuzdeM
	 TQ1FUpTswZvgnx7lQs3U5c+cnUDJIlV/j8i99UC34s5WykIpDLqh4uFUPA/fzChKSEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=KpUCnwfTIh4trpUbvRbparGHHQvkbfqUHZeTHsySCek=;
	b=CiAigAgTxmTbCMCaZrt/6D4ZZzvoM+KUh7IiQ/6TKSJC4WEQ0lSdG3SP/eQItJT48+tH
	 cXImljKQAwT+AgzKHRz/KN2hiU8QOeY0m6UWA/TF7OML3ZuzELMvhzR6RrB90hqAWznqx
	 8KhXCq81w2kTiFFeiy4xuSOy5dZ4MzZ9URblhhHGKJrA7jzkQySLueaqD4KdXIcq3iZmp
	 NSbkH0QXmixqaBnztqVO4ADB/hYoN6vrIzjYJR3ZCmHdfJMY1PJ0QlgFkEXFqM0mt9Pwx
	 Tff9aqt0hmtJ1eCzlH+c95/rOgMLwfL1UfM5fTktlkpjuAY9Lhn/31yadksy7Vhyg9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=APH5lv3O;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB761606A334
	for <kvm@vger.kernel.org>; Tue, 22 Dec 2026 08:49:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB761606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=APH5lv3O
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f5675d6bc8so5087995ad.1
        for <kvm@vger.kernel.org>; Tue, 22 Dec 2026 00:49:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797929348; x=1798534148; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KpUCnwfTIh4trpUbvRbparGHHQvkbfqUHZeTHsySCek=;
        b=APH5lv3OOraSYN7pc0gKf3ycvndpUy3pD8bqg+GMNz2h7vn78Q9CKIZzhwIDfKjmge
         bgjEDlTHPUlBa0gj/vDJGnDZgI9zROXOUVfHuEZ1W03HK/nH0OmYnGA/Uuk8nXxO0Nvb
         27lZmFszur/CogjZpN6ezA5zYp3ZsUX5GETc8rgRJ3YkhGFhq4g5b6M2XCWpeOZycYSy
         xh93tSHRL2ITk1WZPAI0SC9q6LgXjn1PpiojaYMDFbHJD2EcUttbD9uF0hyk5ESUpQJI
         NxlO2aEIagIiBDJFJbrJgI5NlCbo9W5AjTLfxOjDbTW4jO24I++ornnExCKvdvC18tH/
         s08g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797929348; x=1798534148;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KpUCnwfTIh4trpUbvRbparGHHQvkbfqUHZeTHsySCek=;
        b=vi4XFcd/BwPzxgsb0MPl1q4ra/UFxe5A7g+wDnHOKs2AyepFOmrDuumOHxB7h7vMGE
         LagbSsyokBh1T6/BIWyZe/eAwf1N0glwmcZ92efwWzLX4nGDirK1qgcbkJqcGEjls2QC
         ig070RSAlWfJB1MnUOiFMXfHWgTZQWgrYg2TeNKDSVkpPWys0hTufXEO6ie61Njtkbyl
         UD6I0a1b1UgvKfoUAZHLSDy/XOBtzOI+mlJoUZxsclx4GF+ghhbGy8eWJgI3bx9DAg/c
         9GPTUvllQQXD9xmF1mmjmYnPXij030zRAzgwAX92+v4n1QTjLdFOpNd6ec5ZxE1/L29A
         Wx3A==
X-Forwarded-Encrypted: i=1; AL+hErE/RgPpY85wP/DIFI/z1ZDZCT/2mtDjlqQW35JxR5zNy7/JOwxT5oNGWQP3X8I+Q5d3Yo0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEC4MSOwOzgQKCNB0meJS30t48xZ29XmhZ8n7vjdDnVU3bwtOd4
	eNnkDQJj12UsR6X5q47FGH2fKwz6urHqL5pOlj6LKH2D46LsKU4OHxMW
X-Gm-Gg: AZFdTZcvSpVaiPLNmuaX4vHXp0mpr3ocztpaY8g7MaR80sjm76so2ROya2Dh41YIO7z
	mQTgfdYK2t2SiA8uhS7ZhCiyG2nPuo/7HspZY+52oXCSmP5xQOdYQd+5O1KYTpxZGuqw+ILJ679
	CAtmbBPrV/NL8rz7Tqe1fiafE314A3q3XOCrdERXvTTd4GmaZ5/rC+18GrznwdQy0JB9gPqXxVp
	MqwH1blkDFEIoRcPe8M/R93TJsy4wkMn4AQUu0El2WcGosn8PCOJ/+Fvikp+9F88LUrmmXgDjTH
	cWU4kqu5RVJP2+xggzohsrWkXSIqnjsjl6uJfPm20d1k3z6v5UEO6doKOu1VOGwB0aA3GVR1FLv
	AUwRmwif6Uj94Al5jJ606Q64bobgmx8HIaF8vpIs5bBhHxkKPsaSAFhU4njhWyqsR1F8qxZqdbV
	1bFlMBCiCKR2BMQJNzHnv5khUW3DycTGY1V04rX08SqCr+4/6p9IDvkOO0AhRk2COm/FuSnM5Ib
	QWCOxmf0mYVzazxUMY2Q6oFAgW2rN/kf9sQBMxo9A77V8GHmztB6AX9RLCrBRDTzL+iBysY55FR
	YsJsOfNHYItD2UFkPNw9Z2c1TBJPgX4im3EkZFKhx4g0zcpYIfhl/en62Rmf9xweOCuGioGYLWS
	P3WeAwZHUqQrN3HXlm7sFlkOvJ45wBlaYxf49NVIQ8hLlGZDnWamdzLaEYnJB21LrG9k=
X-Received: by 2002:a17:903:40d1:b0:2e9:8505:5471 with SMTP id d9443c01a7336-2f771d4aa44mr12166795ad.7.1797929348182;
        Tue, 22 Dec 2026 00:49:08 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f746e666d6sm33367725ad.56.2026.12.22.00.49.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 00:49:07 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Qiliang Yuan <qiliang.yuan@linux.dev>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
 Eugenio =?utf-8?q?P=C3=A9rez?= <eperezma@redhat.com>, kvm@vger.kernel.org,
 virtualization@lists.linux.dev, netdev@vger.kernel.org,
 Jiaming Fan <fan.jiaming@hotmail.com>,
 Janis Edvarts Lacis <janislacis06@gmail.com>
Subject: Re: [PATCH v2] vhost/net: drop the second grace period from
 vhost_net_release()
In-Reply-To: <20261221-feat-vhost-net-release-gp-v2-1-b0a6a33e4d3e@linux.dev>
References: <20261221-feat-vhost-net-release-gp-v2-1-b0a6a33e4d3e@linux.dev>
Date: Tue, 22 Dec 2026 16:49:03 +0800
Message-ID: <179792934347.1994702.709020907616466899@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Qiliang,

On Mon, Dec 21, 2026 at 09:10:10PM -0500, Qiliang Yuan wrote:
> V1 -> V2:
> - Say that vhost-net sets use_worker, which is what makes
>   vhost_dev_cleanup() wait for a grace period (Yaohan Li)
> - Note in vhost_workers_free() that vhost-net relies on its grace
>   period (Jiaming Fan)
> - Drop the Fixes tag, as this is an optimization, and cite
>   803b45f83129 in the message instead (Janis Edvarts Lacis)

Thanks for updating the commit message to document the use_worker
dependency, adding the cross-reference comment in vhost_workers_free(),
and sharing your experimental_zcopytx=1 + KASAN verification results
earlier on v1.  The v2 changes look clear and complete to me (I have not
independently re-tested v2).

Best regards,
Yaohan Li
