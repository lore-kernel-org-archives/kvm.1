Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798753236;
	b=Yx2mtOvpLs5nmzQVxUdqifRxqjtNnVDMYjCu32PmnMyu1tvwh3k62oiDgT+SS/7SqCUm
	 Vx1Uktp7qi5J8Cm91fIU9vP5EM4h35QmYyYSXG0Tpmhp9CB4uZcU2xJQN0bbsfpW9QU6v
	 mBNosQd1gOzSQI8uCdPr09DvOcyF73ki3y5Dkr8wMqt8Q9r4RqGuiHA5ALsQ9NeRK/LzX
	 KEDCEZpiCyMNPuWoIfE3B6DovmOJRERKa2EFOWEDnV84WttV4mMOYTcgDMMXxigxJy75K
	 HyUg8DMO94offrGbR4MGHRLAZhdrsrCbSb9+It/ohukwXpMVavTVsBlfQ6oI5F1gztQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798753236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=V2wZYFyWdZYQHUsXWzWAsYFRvi3NVqNlqrWdtWmy3dM=;
	b=agX54Y1h6kqzkvrwPX6eI7+JZXONiAsHLveNW9h69a3/AOO3bm6jNRLkxucQBO9QTgHD
	 F6TBOpRaFZVJ0fgOqSiQShPaiLsOLzO7Xm65Nf2qdwbDGDBPr9sXiVpXQGyg73DgIXS2E
	 ZrolzkL9QVkvU+yaGe4vA40N9Vkx9VqKgty9A0LXXx8Nukl+eQTv6jELgmfGQlXRi5hed
	 Ig6Rg2fGZLHat1A+HqYxuIfpuxxRV9y4Zfmp+kvPYfNWEnudBdqvF40Q/lk4hB9SNmCRI
	 1DGecYTlLa06YdeB3z7/WvqYMfT9C82WbKXQ+xU0gaW72cVDYpF12kCdhiN8y4TFGmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NqoCNgxy;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E6B2606A31F
	for <kvm@vger.kernel.org>; Thu, 31 Dec 2026 21:40:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E6B2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NqoCNgxy
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-386bd881d39so14077775eec.1
        for <kvm@vger.kernel.org>; Thu, 31 Dec 2026 13:40:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798753235; x=1799358035; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V2wZYFyWdZYQHUsXWzWAsYFRvi3NVqNlqrWdtWmy3dM=;
        b=NqoCNgxyA8UGYo+D2dz/QPyJuJpGbeUj3DiufHMnNDg86BuHP4njTy8zYaIb29b+W0
         pi1O8vFtbkDJsN2Sy5Hf34IEkp2itbYmFmasQeNcjjwe2u3qXSmWzNcVb23H1KNeywNX
         UrNkI6C5fS3eUtLUCai0g3PiMbBEaRfEI2FykksfB+3pLtsiUIYocLbJDGo7F6QlPXvS
         L+tLy2DvAi/DDDG4oHgvp7gDEqc2DA8hv4WZ5ISgL/FrILlNp5X1ZUp4onnK/19i0xQC
         /NGan3ey6hL9+TieuFhJfOgDie4it8jquwyVJ5IYyjgIjtfOYuYx6B3EZImfqu18m7O6
         5cvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798753235; x=1799358035;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V2wZYFyWdZYQHUsXWzWAsYFRvi3NVqNlqrWdtWmy3dM=;
        b=CA0JrRqKS+3K4217CZAXE29QRssTi2CsKKggox4JDzcFsZ9aVZZm370q8vnJWgDyH7
         vCFkAq9zQN82BNrM9STyLt0uQeIU3x3Q5JTuFIqu8747t9Ms/pZMibj4I0ZD5z8xwNue
         3ZatVvufBB4iB2bclse0K/u0e0FNZyzt79Ra/gv1vl1/1uTHgIlQEaaeX/WRXt5RKGEM
         Dg2y6kMr2ylhQeE03Bb85jK8c2dCl58EUBeLmvZVybCOla0DF4oXyM5V0b7/Ea8QGhsc
         RjtXk6hSuE/iWu+KpvkdRWc33OABEgWTNmzq+rg/xSQWCPZP7dKZzy4QWYOjTaVBD7KR
         9vnA==
X-Forwarded-Encrypted: i=1; AL+hErGjCqlNa5ScSMCgOYrwNk0rPbKX7ExasctZDoByOHcczoC8DIXhpILio1aYmhesjk9Lp+Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEbYAxVXqYZKcI2MOE2FeoD2a2g6YHb9oImde/hIKXjX1WGtVa
	36+rRaoWY+VFzc0RIjXTnUwbgdpM1LaucZMiMGNHI7NH233o2uJXs3AT9qC7tWBHui/rkg==
X-Gm-Gg: AZFdTZfEokOPMyv3NThtp2oBK38417zvbqYYO1XruWq1j+Za4Uz1rgaEpwncFXUteTX
	B4tmlXYoK7hWs1Ppr0F0bXJuU82EDsVR9vgw8zlKSoUoekXc0h5bX1e8aCQCMUbrcV5hDtDWU1J
	zvfC2WzsvSlxNh5zGFbsGrKaD3pV1sV2VTdiNpovpKIZ6cVj8ZkT2N6KzG30Xr2jn3wtQuVBpb3
	4pmAGuTaA0nIVuUzu309PQ/AX/sMZ/qkbkAHHRJONBxzWCXVufcftJsritokrSVcXSQMIXpprCW
	DEP6PHmcgZiOSEFmCUn3mIlbt9f8pO/OtigGHmh7r1tLvWV3Or0Be01ZBfuxsjKTTxENgI1aken
	pjbSU/nIP2/WY9naHJNB3nm1CAeZ7kW+dWdJtEjIf0mxnay8ls9cItw/Svcac37Cw+YkeC+mK2n
	0A2hHZcJsiE3IDqJBWnmyUxtf8+0CZj65lCYBBwl55Kr4lrq8fK71eOazC5uZyreozTMitETJKB
	zr+TM/nxTcWeMyY/v4TLhcnLVqG3LOFz5T6CvzVJ/hCZdHDvCGRXUSpT+13hVEXFVweSg3LVqZw
	OWMLq2JnBq8VWmdCNHlWLcFhplvHd/Y5kew=
X-Received: by 2002:a05:7301:e81:b0:38a:b47a:1a2c with SMTP id 5a478bee46e88-38b2789b702mr49995461eec.17.1798753235455;
        Thu, 31 Dec 2026 13:40:35 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm140283090eec.24.2026.12.31.13.40.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 13:40:35 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Mike Christie <michael.christie@oracle.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH] vhost-scsi: sync RCU readers when freeing workers
Date: Fri,  1 Jan 2027 05:40:27 +0800
Message-ID: <20261231214027.3330766-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231203145.3228893-1-0xbeac@gmail.com>
References: <20261231203145.3228893-1-0xbeac@gmail.com>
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

Hi,

Please disregard and drop this patch. Re-checking commit 5efd97e6f0c7
("vhost: synchronize with RCU readers when freeing workers"),
vhost_scsi_release() already stops its virtqueues in vhost_dev_stop()
before calling vhost_dev_cleanup(&vs->dev, false), so sync=false is
intentional and this race is not reachable.

Sorry for the noise.

Regards,
Yuansheng
