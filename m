Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796121127;
	b=uftJYYdwLLzIM1PXm8JXzILWR4S/kdPHZhtuEPzBsQly736tJZrXZP0FBHBlMQbS3RxZ
	 t4tohBlRW4d5gVGCV5BuYMWNkvALYWb3+DMnT+eFxhrLlr/rBu+Zl8mZrmonTH/wBZXOE
	 nO3UeTKA0GIfkQhO/JyxW0SYJ7sVIYg5bcU0nLBFPuqRII7wVcdF/0kjLqv1c+KhHS2GV
	 2kpy1+fx+q1XBOZSu5C6ic+nvFhrXey3P2+7zboMfW9doCX9xoFc0twhZoMKDmBmWVjlw
	 OoS9kBmrG6U5zEdDi8kEvD+2vviHN2fPKs2M9Nuwa55rQ3uqT5j6qtaeBPMbUQ8vpcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796121127;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=AkRitSUIYYj0ukryZRTejmPn7PMC9aQJ/BIH7axR1AY=;
	b=2PjS6P6u3Hc8bhOUVFIPVKLKskyoVCRmYVlKC/QpIjZ1Wg+Z1NHN8WxQrXeKaZHRvvQL
	 c5iRhOlXKUdwaBS55m5WFyiudle+O5slaWCB7DmdxawyATLHH5HcQk/gboXJyh5RvJbnL
	 6++eUquCTidVb60FSlJcSIa1u7e9TVhTdzwhSgSyTi38UcC6XykWk8AMFuIWcEt/1ZibJ
	 K08mQcs2wT+TYnJDJ/ceK4rp/kS7XnFLa3ZhuupBQErUkH9ZpLXcAQGY0E2+ZNo1bwcXE
	 B6TSuZEO0tnkB/E9aYYafTIlovkaU3mllBWesfHNRjjfW0BMbZTXq5XKzc7z78Nxf6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GSjXyRdN;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F532606A329
	for <kvm@vger.kernel.org>; Tue,  1 Dec 2026 10:32:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F532606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GSjXyRdN
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so85651715e9.3
        for <kvm@vger.kernel.org>; Tue, 01 Dec 2026 02:32:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796121126; x=1796725926; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AkRitSUIYYj0ukryZRTejmPn7PMC9aQJ/BIH7axR1AY=;
        b=GSjXyRdNUkLf6wHqKbmxEB09kgRJMSyyGyqIw66wsMEDkHogEHe39cy35+0ynJPi5G
         tFLY2B2wzsFnhHyTpOvjM5XLlLcDLYdH9nZ5OURmPK2q/ZId56L4Lz0Mq6fNpGYQopJ6
         Owzx2LsEp7dQwiRsQcffwFRiqbsC/fXBp9dUbmeyzpvG7U7W5XjE7Q8gnY0rYaUSQtap
         8d3gNV+jU3eY4eGRt5nbYtm/+L01ske5uI73wWC0kk9T8AC1UIVxwmQ/FU74vjxzm3Pv
         8vk5yqUgYmYTUo3m0e9Ju4Sr83rhSa26j7Asu/+o9lc9y74mvDsLOV5aU7Czrpnklm25
         10Gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796121126; x=1796725926;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AkRitSUIYYj0ukryZRTejmPn7PMC9aQJ/BIH7axR1AY=;
        b=rbFjrKgO+lwEao2vaKpnOPPSoFqgd01JECMsxA010sLuUUVrs/AbVjI0RlU7EwlIea
         jZjOfKWF65m32X3jEta1aLHxd6nVnOUHxFAuA5xJ5jo1BHWgpFUP8+sTW6LjP9Wbr400
         CVo/kf5dUFfxc6HYGWMGpZjRlKmXFaznq9z09bwBtU8QUbcj3LEsvKlh/3DglKgbD54F
         Vd1CN58I5J34AAQD7+MHpE9XD7eivXVIHU5KDSuml/JSWN5mZJyfiKXslpP1dFksm4Ow
         oq5SyIVsoJOzvTmWXmqRAJIKV4cmVRnH4C45klElGnkltVoeJNnyL96ieuayI/r24dOe
         jpsw==
X-Forwarded-Encrypted: i=1; AL+hErFkQS+Y4S0QtjEbDCFjQ4cQeazTZSqibCzGliw/zomFh/SX2ICVXIdD96uH/XKACGewSwA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9KMKxykf8waEGcKta+Fts6kl5CIbFT98cxFNT7ON0Bg1oGhZMo
	W8l+CqxzRD9chf2AvGI5jQb7XKxNd/5dJ5iTfFc8RzR3eMH0Xcr8wszh
X-Gm-Gg: AZFdTZczX5OKJrrCoq5eN2BZePoYsEr3vy7VLRjUUQs141a3FclKjHLDZqT4J+R/wTs
	HN0GFfP4oF4NgTTEMQWFOysBTsZG7ZB5aocdK0qEbQX6gcuZ3mJTJ3U7HO653ekChZ+ORznKyTZ
	4aYpDIk0TKs6Bs8BlKriRXuJipFpoX1//hJkLD6H93437vvty6qKr+Zy0gql8g+6B62gSYxZdBH
	vnXPf/Vzm5L9mvJZirrvq7Jf3bLw5o6micDmeTooADNyPTPwFUDpO0FmnnetJ4wAgljonadl/ED
	w5GYaGv+v1itANc2FC7c9ZIHP8dDNNY4xJqUquMVqn58fyfmOi8GTc/WwGxSPMvfjSBeLiJS/tk
	AAVFTHN/SLyHN9NSDLxngL3+lZTKhpGmmUSRG/Trws70E+l5k/kIG5ZjM2L/bla/efPzr75QU7S
	nN5FHGYZfOcuax7z0Fa1Is6Zzk4L8hosJghk5y7hQp4Hj8qKTtxulLDLMFdzovIvgWO2yW7ppsZ
	qFBWScs/Y8qDTGUmo6mc6IxNe0gmetEovXrNZkXRjyZv7d2MY7/yiX7DM9e8WtJSD4USCPkGBDQ
	6im9hjvddzMe7yLuvaBbRxpCtINLot6HI0nUwleBUZ3B5Q3xMIDxP7XmPdnZss9m
X-Received: by 2002:a05:600c:37c9:b0:4a4:4d57:8487 with SMTP id 5b1f17b1804b1-4bb887fe7f7mr624006485e9.5.1796121125438;
        Tue, 01 Dec 2026 02:32:05 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906cdcc1sm643638815e9.2.2026.12.01.02.32.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 02:32:04 -0800 (PST)
Date: Tue, 1 Dec 2026 10:31:59 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "H. Peter Anvin" <hpa@zytor.com>
Cc: Sohil Mehta <sohil.mehta@intel.com>, Dave Hansen
 <dave.hansen@intel.com>, Dave Hansen <dave.hansen@linux.intel.com>,
 Borislav Petkov <bp@alien8.de>, Thomas Gleixner <tglx@kernel.org>, Ingo
 Molnar <mingo@redhat.com>, x86@kernel.org, Xin Li <xin@zytor.com>, Andy
 Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>, Binbin
 Wu <binbin.wu@linux.intel.com>, Tom Lendacky <thomas.lendacky@amd.com>,
 "Chang S . Bae" <chang.seok.bae@intel.com>, Chao Gao <chao.gao@intel.com>,
 Sean Christopherson <seanjc@google.com>, Paolo Bonzini
 <pbonzini@redhat.com>, kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] x86/fred: Consolidate the FRED stack pointer
 assignments
Message-ID: <20261201103159.2e083365@pumpkin>
In-Reply-To: <712DC603-0E37-4B39-AE44-3446A198B40A@zytor.com>
References: <20261124200659.471685-1-sohil.mehta@intel.com>
	<8525439b-5b3e-4eed-a09f-f387d8377013@intel.com>
	<6F472667-8E3B-4CA7-BC38-27C55B8354AA@zytor.com>
	<1a3ebcfc-dbb0-48eb-9674-7c34e5fdcb2d@intel.com>
	<e618f284-c9ab-4655-a80c-0acc915dc275@intel.com>
	<af9593ed-7ff4-4194-80cf-278acc8d5093@intel.com>
	<c0016f0b-0513-415c-9a49-a5bd8b04c618@intel.com>
	<712DC603-0E37-4B39-AE44-3446A198B40A@zytor.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 30 Nov 2026 16:06:43 -0800
"H. Peter Anvin" <hpa@zytor.com> wrote:

> On November 30, 2026 4:02:52 PM PST, Sohil Mehta <sohil.mehta@intel.com> wrote:
> >On 11/30/2026 3:48 PM, Dave Hansen wrote:  
> >> On 11/30/26 15:43, Sohil Mehta wrote:  
> >>> KVM doesn't write to the same MSR as the kernel. KVM reads the value and
> >>> writes to the VMCS field HOST_IA32_FRED_RSP1.  
> >> 
> >> This is all optimization, right? How about the series just does rdmsr()
> >> for now. It's the smallest amount of code. Start there. Optimize later.  
> >
> >Yes, we could do the optimization later.
> >
> >Sean's request originated here:
> >https://lore.kernel.org/all/aahchI7oiFrjFAmb@google.com/
> >
> >"The simplest approach would be to read the actual MSR.  _If_ using a
> >per-CPU read provides meaningful performance benefits over RDMSR, ...
> >then have the kernel provide a dedicated accessor."
> >
> >So, I am assuming he is still okay with deferring the optimization.
> >
> >FWIW, I measured the cycle difference between the per-CPU read and the
> >MSR read. It was ~6x more with the MSR read but with all the things
> >happening during vCPU load 3 MSR reads shouldn't matter much.
> >
> >  
> 
> The one reason I see to avoid rdmsr is the idea of "frustrate an attacker" by resetting fixed-value control registers when convenient.
> 

Unless you make writes to the per-cpu variables fault aren't they likely
to be just as easy to overwrite?

David
